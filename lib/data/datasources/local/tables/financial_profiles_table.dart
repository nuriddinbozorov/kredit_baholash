import 'package:drift/drift.dart';

import 'clients_table.dart';

class FinancialProfilesTable extends Table {
  @override
  String get tableName => 'financial_profiles';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get clientId =>
      integer().references(ClientsTable, #id, onDelete: KeyAction.cascade)();
  RealColumn get monthlyIncome => real()();
  RealColumn get monthlyExpenses => real()();
  RealColumn get existingDebt => real().withDefault(const Constant(0))();
  RealColumn get savings => real().withDefault(const Constant(0))();
  RealColumn get assetsValue => real().withDefault(const Constant(0))();
  BoolColumn get hasProperty => boolean().withDefault(const Constant(false))();
  BoolColumn get hasCar => boolean().withDefault(const Constant(false))();
  RealColumn get debtToIncomeRatio => real().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
