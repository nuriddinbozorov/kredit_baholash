import 'package:drift/drift.dart';

import 'clients_table.dart';

class LoanApplicationsTable extends Table {
  @override
  String get tableName => 'loan_applications';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get clientId =>
      integer().references(ClientsTable, #id, onDelete: KeyAction.cascade)();
  RealColumn get amount => real()();
  IntColumn get termMonths => integer()();
  TextColumn get purpose => text().withLength(min: 1, max: 50)();
  RealColumn get interestRate => real().withDefault(const Constant(0))();
  DateTimeColumn get applicationDate =>
      dateTime().withDefault(currentDateAndTime)();
  TextColumn get status => text().withDefault(const Constant('pending'))();
}
