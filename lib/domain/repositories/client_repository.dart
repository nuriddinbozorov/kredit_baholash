import '../entities/client.dart';
import '../entities/credit_history.dart';
import '../entities/financial_profile.dart';

abstract class ClientRepository {
  Stream<List<Client>> watchAll();
  Stream<List<Client>> watchSearch(String query);
  Future<Client?> getById(int id);
  Future<int> create(Client client);
  Future<void> update(Client client);
  Future<void> delete(int id);
  Future<int> count();

  Future<FinancialProfile?> getFinancialProfile(int clientId);
  Stream<FinancialProfile?> watchFinancialProfile(int clientId);
  Future<void> saveFinancialProfile(FinancialProfile profile);

  Future<CreditHistory?> getCreditHistory(int clientId);
  Stream<CreditHistory?> watchCreditHistory(int clientId);
  Future<void> saveCreditHistory(CreditHistory history);
}
