import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/financial_profiles_table.dart';

part 'financial_profiles_dao.g.dart';

@DriftAccessor(tables: [FinancialProfilesTable])
class FinancialProfilesDao extends DatabaseAccessor<AppDatabase>
    with _$FinancialProfilesDaoMixin {
  FinancialProfilesDao(super.db);

  Future<FinancialProfilesTableData?> getByClientId(int clientId) =>
      (select(financialProfilesTable)
        ..where((t) => t.clientId.equals(clientId)))
          .getSingleOrNull();

  Stream<FinancialProfilesTableData?> watchByClientId(int clientId) =>
      (select(financialProfilesTable)
        ..where((t) => t.clientId.equals(clientId)))
          .watchSingleOrNull();

  Future<int> upsert(FinancialProfilesTableCompanion companion) =>
      into(financialProfilesTable).insertOnConflictUpdate(companion);

  Future<int> deleteByClientId(int clientId) =>
      (delete(financialProfilesTable)
        ..where((t) => t.clientId.equals(clientId)))
          .go();
}
