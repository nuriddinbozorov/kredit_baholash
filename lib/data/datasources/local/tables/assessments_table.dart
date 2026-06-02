import 'package:drift/drift.dart';

import 'loan_applications_table.dart';

class AssessmentsTable extends Table {
  @override
  String get tableName => 'assessments';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get applicationId => integer().references(
    LoanApplicationsTable,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get modelType => text().withLength(min: 1, max: 20)();
  RealColumn get riskProbability => real()();
  IntColumn get riskScore => integer()();
  TextColumn get riskCategory => text().withLength(min: 1, max: 10)();
  TextColumn get decision => text().withLength(min: 1, max: 10)();
  RealColumn get confidence => real().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
