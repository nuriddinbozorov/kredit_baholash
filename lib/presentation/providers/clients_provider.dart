import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/client.dart';
import '../../domain/entities/credit_history.dart';
import '../../domain/entities/financial_profile.dart';
import '../../domain/repositories/client_repository.dart';
import 'database_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final clientsListProvider = StreamProvider<List<Client>>((ref) {
  final repo = ref.watch(clientRepositoryProvider);
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) return repo.watchAll();
  return repo.watchSearch(query);
});

final clientDetailProvider =
    FutureProvider.family<Client?, int>((ref, id) async {
  final repo = ref.watch(clientRepositoryProvider);
  return repo.getById(id);
});

final financialProfileProvider =
    StreamProvider.family<FinancialProfile?, int>((ref, clientId) {
  final repo = ref.watch(clientRepositoryProvider);
  return repo.watchFinancialProfile(clientId);
});

final creditHistoryProvider =
    StreamProvider.family<CreditHistory?, int>((ref, clientId) {
  final repo = ref.watch(clientRepositoryProvider);
  return repo.watchCreditHistory(clientId);
});

class ClientFormNotifier extends AutoDisposeNotifier<Client?> {
  @override
  Client? build() => null;

  Future<int> save(
    Client client,
    FinancialProfile profile,
    CreditHistory history,
    ClientRepository repo,
  ) async {
    final int clientId;
    if (client.id != null) {
      await repo.update(client);
      clientId = client.id!;
    } else {
      clientId = await repo.create(client);
    }

    await repo.saveFinancialProfile(profile.copyWith(clientId: clientId));
    await repo.saveCreditHistory(history.copyWith(clientId: clientId));
    return clientId;
  }
}

final clientFormProvider =
    NotifierProvider.autoDispose<ClientFormNotifier, Client?>(
  ClientFormNotifier.new,
);
