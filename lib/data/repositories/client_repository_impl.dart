import '../../domain/entities/client.dart';
import '../../domain/entities/credit_history.dart';
import '../../domain/entities/financial_profile.dart';
import '../../domain/repositories/client_repository.dart';
import '../datasources/local/app_database.dart';
import '../models/client_mapper.dart';

class ClientRepositoryImpl implements ClientRepository {
  final AppDatabase _db;

  ClientRepositoryImpl(this._db);

  @override
  Stream<List<Client>> watchAll() =>
      _db.clientsDao.watchAll().map(
        (rows) => rows.map(clientFromDb).toList(),
      );

  @override
  Stream<List<Client>> watchSearch(String query) =>
      _db.clientsDao.watchSearch(query).map(
        (rows) => rows.map(clientFromDb).toList(),
      );

  @override
  Future<Client?> getById(int id) async {
    final row = await _db.clientsDao.getById(id);
    return row != null ? clientFromDb(row) : null;
  }

  @override
  Future<int> create(Client client) =>
      _db.clientsDao.insertClient(clientToCompanion(client));

  @override
  Future<void> update(Client client) async {
    await _db.clientsDao.updateClient(clientToCompanion(client));
  }

  @override
  Future<void> delete(int id) async {
    await _db.clientsDao.deleteClient(id);
  }

  @override
  Future<int> count() => _db.clientsDao.count();

  @override
  Future<FinancialProfile?> getFinancialProfile(int clientId) async {
    final row = await _db.financialProfilesDao.getByClientId(clientId);
    return row != null ? financialProfileFromDb(row) : null;
  }

  @override
  Stream<FinancialProfile?> watchFinancialProfile(int clientId) =>
      _db.financialProfilesDao
          .watchByClientId(clientId)
          .map((row) => row != null ? financialProfileFromDb(row) : null);

  @override
  Future<void> saveFinancialProfile(FinancialProfile profile) async {
    await _db.financialProfilesDao.upsert(financialProfileToCompanion(profile));
  }

  @override
  Future<CreditHistory?> getCreditHistory(int clientId) async {
    final row = await _db.creditHistoriesDao.getByClientId(clientId);
    return row != null ? creditHistoryFromDb(row) : null;
  }

  @override
  Stream<CreditHistory?> watchCreditHistory(int clientId) =>
      _db.creditHistoriesDao
          .watchByClientId(clientId)
          .map((row) => row != null ? creditHistoryFromDb(row) : null);

  @override
  Future<void> saveCreditHistory(CreditHistory history) async {
    await _db.creditHistoriesDao.upsert(creditHistoryToCompanion(history));
  }
}
