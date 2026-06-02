import 'package:drift/drift.dart';

class ClientsTable extends Table {
  @override
  String get tableName => 'clients';

  // Eslatma: min uzunlik cheklovlari olib tashlandi — bo'sh/qisqa
  // qiymatlar DB darajasida InvalidDataException bermasligi uchun.
  // Majburiy maydonlar UI validatorlari (AppValidators) orqali tekshiriladi.
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fullName => text().withLength(max: 100)();
  DateTimeColumn get birthDate => dateTime()();
  TextColumn get gender => text().withLength(max: 10)();
  TextColumn get maritalStatus => text().withLength(max: 20)();
  IntColumn get dependentsCount => integer().withDefault(const Constant(0))();
  TextColumn get educationLevel => text().withLength(max: 30)();
  TextColumn get employmentStatus => text().withLength(max: 30)();
  RealColumn get employmentYears => real().withDefault(const Constant(0))();
  TextColumn get region => text().withLength(max: 40)();
  TextColumn get phone => text().withLength(max: 20)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
