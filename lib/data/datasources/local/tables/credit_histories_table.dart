import 'package:drift/drift.dart';

import 'clients_table.dart';

class CreditHistoriesTable extends Table {
  @override
  String get tableName => 'credit_histories';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get clientId =>
      integer().references(ClientsTable, #id, onDelete: KeyAction.cascade)();
  IntColumn get previousLoansCount =>
      integer().withDefault(const Constant(0))();
  IntColumn get defaultsCount => integer().withDefault(const Constant(0))();
  IntColumn get latePaymentsCount =>
      integer().withDefault(const Constant(0))();
  IntColumn get maxDelayDays => integer().withDefault(const Constant(0))();
  IntColumn get currentCreditScore =>
      integer().withDefault(const Constant(600))();
  RealColumn get totalCreditUsed =>
      real().withDefault(const Constant(0))();
  RealColumn get oldestAccountYears =>
      real().withDefault(const Constant(0))();
}
