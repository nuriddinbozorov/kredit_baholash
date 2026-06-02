import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/clients_table.dart';

part 'clients_dao.g.dart';

@DriftAccessor(tables: [ClientsTable])
class ClientsDao extends DatabaseAccessor<AppDatabase>
    with _$ClientsDaoMixin {
  ClientsDao(super.db);

  Stream<List<ClientsTableData>> watchAll() =>
      select(clientsTable).watch();

  Future<List<ClientsTableData>> getAll() =>
      select(clientsTable).get();

  Stream<List<ClientsTableData>> watchSearch(String query) {
    final q = '%$query%';
    return (select(clientsTable)
      ..where(
        (t) => t.fullName.like(q) | t.phone.like(q),
      )
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
  }

  Future<ClientsTableData?> getById(int id) =>
      (select(clientsTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insertClient(ClientsTableCompanion companion) =>
      into(clientsTable).insert(companion);

  Future<bool> updateClient(ClientsTableCompanion companion) =>
      update(clientsTable).replace(companion);

  Future<int> deleteClient(int id) =>
      (delete(clientsTable)..where((t) => t.id.equals(id))).go();

  Future<int> count() async {
    final countExp = clientsTable.id.count();
    final query = selectOnly(clientsTable)..addColumns([countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }
}
