import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kredit_baholash/data/datasources/local/app_database.dart';
import 'package:kredit_baholash/data/repositories/client_repository_impl.dart';
import 'package:kredit_baholash/domain/entities/client.dart';

void main() {
  late AppDatabase db;
  late ClientRepositoryImpl repo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = ClientRepositoryImpl(db);
  });

  tearDown(() async {
    await db.close();
  });

  final testClient = Client(
    fullName: 'Test Mijoz',
    birthDate: DateTime(1990, 1, 15),
    gender: 'male',
    maritalStatus: 'single',
    dependentsCount: 0,
    educationLevel: 'bachelor',
    employmentStatus: 'more_7_years',
    employmentYears: 8,
    region: 'tashkent_city',
    phone: '+998901234567',
    createdAt: DateTime.now(),
  );

  test('create and getById', () async {
    final id = await repo.create(testClient);
    expect(id, isPositive);

    final found = await repo.getById(id);
    expect(found, isNotNull);
    expect(found!.fullName, equals('Test Mijoz'));
    expect(found.gender, equals('male'));
  });

  test('count returns correct number', () async {
    expect(await repo.count(), equals(0));
    await repo.create(testClient);
    expect(await repo.count(), equals(1));
    await repo.create(testClient.copyWith(fullName: 'Second Mijoz'));
    expect(await repo.count(), equals(2));
  });

  test('update client', () async {
    final id = await repo.create(testClient);
    final updated = testClient.copyWith(id: id, fullName: 'Yangilangan Mijoz');
    await repo.update(updated);

    final found = await repo.getById(id);
    expect(found!.fullName, equals('Yangilangan Mijoz'));
  });

  test('delete client', () async {
    final id = await repo.create(testClient);
    await repo.delete(id);
    final found = await repo.getById(id);
    expect(found, isNull);
  });

  test('watchSearch finds by name', () async {
    await repo.create(testClient);
    await repo.create(testClient.copyWith(fullName: 'Alisher Navoiy'));

    final results = await repo.watchSearch('Alisher').first;
    expect(results.length, equals(1));
    expect(results.first.fullName, equals('Alisher Navoiy'));
  });

  test('age calculation is correct', () async {
    final id = await repo.create(testClient);
    final found = await repo.getById(id);
    expect(found!.age, greaterThan(30));
  });
}
