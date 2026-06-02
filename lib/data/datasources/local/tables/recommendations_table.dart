import 'package:drift/drift.dart';

import 'assessments_table.dart';

class RecommendationsTable extends Table {
  @override
  String get tableName => 'recommendations';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get assessmentId => integer().references(
    AssessmentsTable,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get recommendationText => text()();
  TextColumn get mitigationMeasure => text()();
  IntColumn get priority => integer().withDefault(const Constant(1))();
}
