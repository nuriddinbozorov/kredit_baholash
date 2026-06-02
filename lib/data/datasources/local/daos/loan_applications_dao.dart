import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/loan_applications_table.dart';

part 'loan_applications_dao.g.dart';

@DriftAccessor(tables: [LoanApplicationsTable])
class LoanApplicationsDao extends DatabaseAccessor<AppDatabase>
    with _$LoanApplicationsDaoMixin {
  LoanApplicationsDao(super.db);

  Stream<List<LoanApplicationsTableData>> watchByClientId(int clientId) =>
      (select(loanApplicationsTable)
        ..where((t) => t.clientId.equals(clientId))
        ..orderBy([(t) => OrderingTerm.desc(t.applicationDate)]))
          .watch();

  Future<List<LoanApplicationsTableData>> getByClientId(int clientId) =>
      (select(loanApplicationsTable)
        ..where((t) => t.clientId.equals(clientId))
        ..orderBy([(t) => OrderingTerm.desc(t.applicationDate)]))
          .get();

  Future<LoanApplicationsTableData?> getById(int id) =>
      (select(loanApplicationsTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Stream<List<LoanApplicationsTableData>> watchAll() =>
      (select(loanApplicationsTable)
        ..orderBy([(t) => OrderingTerm.desc(t.applicationDate)]))
          .watch();

  Future<int> insert(LoanApplicationsTableCompanion companion) =>
      into(loanApplicationsTable).insert(companion);

  Future<bool> update_(LoanApplicationsTableCompanion companion) =>
      update(loanApplicationsTable).replace(companion);

  Future<bool> updateStatus(int id, String status) async {
    final rows = await (update(loanApplicationsTable)
      ..where((t) => t.id.equals(id)))
        .write(LoanApplicationsTableCompanion(
          status: Value(status),
        ));
    return rows > 0;
  }

  Future<int> count() async {
    final countExp = loanApplicationsTable.id.count();
    final query = selectOnly(loanApplicationsTable)..addColumns([countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }
}
