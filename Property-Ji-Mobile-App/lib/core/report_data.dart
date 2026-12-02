import 'db.dart';
import 'store.dart';
import 'util.dart';

class ReportTable {
  final String title;
  final List<String> headers;
  final List<List<String>> rows;
  final List<String> notes;
  ReportTable(this.title, this.headers, this.rows, {this.notes = const []});
}

class DateRange {
  final DateTime from, to; // inclusive
  const DateRange(this.from, this.to);
  bool has(String? s) {
    final d = parseDate(s);
    return d != null && !d.isBefore(from) && !d.isAfter(to);
  }

  String get label => '${fmtDate(dateStr(from))} to ${fmtDate(dateStr(to))}';
}

String _n(num v) => v % 1 == 0 ? '${v.toInt()}' : v.toStringAsFixed(1);
String d(Rec x, String k) => x.s(k).isEmpty ? '' : fmtDate(x.s(k));

/// The reports of the requirements document. Every figure is calculated from the recorded data, not typed in.
const reportNames = ['Occupancy', 'Dues', 'Collections', 'Arrears by tenant', 'Agreements ending', 'Deposits', 'Maintenance requests', 'Expenses and statements', 'Documents expiring', 'Owner statement'];

Future<ReportTable> buildReport(String name, DateRange r) async {
  switch (name) {
    case 'Occupancy':
      final rows = [for (final x in await Store.sorted(tPrem)) if (true) [x.s('code'), x.s('place'), x.s('type'), x.s('rent'), x.s('status')]];
      return ReportTable(name, ['Unit', 'Block / property', 'Type', 'Rent', 'Status'], rows, notes: []);
    case 'Dues':
      final rows = [for (final x in await Store.sorted(tDue)) if (r.has(x.s('dueDate')) && (x.s('status') == 'Due')) [x.s('no'), x.s('occName'), x.s('premName'), x.s('kind'), x.s('month'), x.s('amount'), d(x, 'dueDate'), dueAlert(x) == 3 ? 'Yes' : '']];
      return ReportTable(name, ['Bill', 'Tenant', 'Unit', 'Type', 'Month', 'Amount', 'Due', 'Overdue'], rows, notes: []);
    case 'Collections':
      final rows = [for (final x in await Store.sorted(tDue)) if (r.has(x.s('paidOn')) && (x.s('status') == 'Paid')) [x.s('no'), d(x, 'paidOn'), x.s('occName'), x.s('kind'), x.s('mode'), x.s('amount'), x.s('lateFee'), x.s('total')]];
      return ReportTable(name, ['Receipt', 'Paid on', 'Tenant', 'Type', 'Mode', 'Amount', 'Late fee', 'Total'], rows, notes: []);
    case 'Arrears by tenant':
      final sums = <String, List<double>>{};
      final names = <String, String>{};
      for (final d in await Store.list(tDue)) {
        if (d.s('status') != 'Due' || dueAlert(d) != 3) continue;
        final v = sums.putIfAbsent(d.s('occId'), () => [0, 0]);
        v[0] += 1;
        v[1] += num_(d, 'amount');
        names[d.s('occId')] = '${d.s('occName')} (${d.s('premName')})';
      }
      final keys = sums.keys.toList()..sort((a, b) => sums[b]![1].compareTo(sums[a]![1]));
      final rows = [for (final k in keys) [names[k]!, sums[k]![0].toStringAsFixed(0), sums[k]![1].toStringAsFixed(2)]];
      return ReportTable(name, ['Name', 'Overdue bills', 'Amount'], rows, notes: [r.label]);
    case 'Agreements ending':
      final rows = [for (final x in await Store.sorted(tOcc)) if (r.has(x.s('end')) && (x.s('status') != 'Vacated')) [x.s('name'), x.s('premName'), d(x, 'start'), d(x, 'end'), x.s('rent'), x.s('deposit'), x.s('status')]];
      return ReportTable(name, ['Tenant', 'Unit', 'Start', 'End', 'Rent', 'Deposit', 'Status'], rows, notes: []);
    case 'Deposits':
      final rows = [for (final x in await Store.sorted(tOcc)) if (true) [x.s('name'), x.s('premName'), x.s('deposit'), x.s('depositAdjusted'), x.s('depositRefunded'), x.s('status')]];
      return ReportTable(name, ['Tenant', 'Unit', 'Held', 'Adjusted', 'Refunded', 'Status'], rows, notes: []);
    case 'Maintenance requests':
      final rows = [for (final x in await Store.sorted(tReq)) if (r.has(x.s('raisedOn'))) [d(x, 'raisedOn'), x.s('title'), x.s('premName'), x.s('priority'), x.s('assignedTo'), x.s('cost'), x.s('status')]];
      return ReportTable(name, ['Raised', 'Issue', 'Unit', 'Priority', 'Assigned to', 'Cost', 'Status'], rows, notes: []);
    case 'Expenses and statements':
      final rows = [for (final x in await Store.sorted(tExpense)) if (r.has(x.s('date'))) [x.s('no'), d(x, 'date'), x.s('head'), x.s('item'), x.s('paidTo'), x.s('amount')]];
      return ReportTable(name, ['Voucher', 'Date', 'Head', 'Details', 'Paid to', 'Amount'], rows, notes: []);
    case 'Documents expiring':
      final rows = [for (final x in await Store.sorted(tDoc)) if (r.has(x.s('expiry'))) [x.s('title'), x.s('kind'), x.s('premName'), d(x, 'expiry'), docAlert(x) == 3 ? 'Expired' : (docAlert(x) == 2 ? 'Soon' : '')]];
      return ReportTable(name, ['Document', 'Type', 'Unit', 'Expiry', 'Alert'], rows, notes: []);
    case 'Owner statement':
      final owners = <String, List<double>>{};
      for (final p in await Store.list(tPrem)) {
        owners.putIfAbsent(p.s('owner').isEmpty ? '(no owner)' : p.s('owner'), () => [0, 0]);
      }
      final prems = {for (final p in await Store.list(tPrem)) p.id: p.s('owner').isEmpty ? '(no owner)' : p.s('owner')};
      for (final d in await Store.list(tDue)) {
        if (d.s('status') != 'Paid') continue;
        final p = await Store.get(d.s('occId'));
        final o = prems[p?.s('premId') ?? ''];
        if (o != null) owners[o]![0] += num_(d, 'total') > 0 ? num_(d, 'total') : num_(d, 'amount');
      }
      for (final e in await Store.list(tExpense)) {
        final o = prems[e.s('premId')];
        if (o != null) owners[o]![1] += num_(e, 'amount');
      }
      final rows = [for (final k in owners.keys) [k, owners[k]![0].toStringAsFixed(2), owners[k]![1].toStringAsFixed(2), (owners[k]![0] - owners[k]![1]).toStringAsFixed(2)]];
      return ReportTable(name, ['Owner', 'Rent collected', 'Expenses', 'Net to owner'], rows, notes: [r.label]);
  }
  return ReportTable(name, ['Report'], const [], notes: ['Unknown report']);
}
