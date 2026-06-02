import 'package:drift/drift.dart';

import 'assessments_table.dart';

class AssessmentFactorsTable extends Table {
  @override
  String get tableName => 'assessment_factors';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get assessmentId => integer().references(
    AssessmentsTable,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get factorName => text().withLength(min: 1, max: 60)();
  RealColumn get factorValue => real()();
  RealColumn get impactWeight => real()();
  TextColumn get direction => text().withLength(min: 1, max: 5)();
}
