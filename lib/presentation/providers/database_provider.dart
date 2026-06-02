import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/local/app_database.dart';
import '../../data/datasources/local/seed_service.dart';
import '../../data/repositories/assessment_repository_impl.dart';
import '../../data/repositories/client_repository_impl.dart';
import '../../domain/repositories/assessment_repository.dart';
import '../../domain/repositories/client_repository.dart';
import 'ml_provider.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final clientRepositoryProvider = Provider<ClientRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return ClientRepositoryImpl(db);
});

final assessmentRepositoryProvider = Provider<AssessmentRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return AssessmentRepositoryImpl(db);
});

final seedServiceProvider = FutureProvider<SeedService>((ref) async {
  final assessmentService = await ref.watch(assessmentServiceProvider.future);
  return SeedService(
    ref.watch(clientRepositoryProvider),
    ref.watch(assessmentRepositoryProvider),
    assessmentService,
  );
});

final appInitProvider = FutureProvider<void>((ref) async {
  final seed = await ref.watch(seedServiceProvider.future);
  await seed.seedIfEmpty();
});
