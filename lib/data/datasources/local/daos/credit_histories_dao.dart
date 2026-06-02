import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/credit_histories_table.dart';

part 'credit_histories_dao.g.dart';

@DriftAccessor(tables: [CreditHistoriesTable])
class CreditHistoriesDao extends DatabaseAccessor<AppDatabase>
    with _$CreditHistoriesDaoMixin {
  CreditHistoriesDao(super.db);

  Future<CreditHistoriesTableData?> getByClientId(int clientId) =>
      (select(creditHistoriesTable)
        ..where((t) => t.clientId.equals(clientId)))
          .getSingleOrNull();

  Stream<CreditHistoriesTableData?> watchByClientId(int clientId) =>
      (select(creditHistoriesTable)
        ..where((t) => t.clientId.equals(clientId)))
          .watchSingleOrNull();

  Future<int> upsert(CreditHistoriesTableCompanion companion) =>
      into(creditHistoriesTable).insertOnConflictUpdate(companion);
}
