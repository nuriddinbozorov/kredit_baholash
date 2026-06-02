import 'package:drift/drift.dart';

class ModelMetadataTable extends Table {
  @override
  String get tableName => 'model_metadata';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get modelType => text().withLength(min: 1, max: 20)();
  TextColumn get version => text().withDefault(const Constant('1.0.0'))();
  RealColumn get accuracy => real().withDefault(const Constant(0))();
  RealColumn get precision => real().withDefault(const Constant(0))();
  RealColumn get recall => real().withDefault(const Constant(0))();
  RealColumn get f1 => real().withDefault(const Constant(0))();
  RealColumn get rocAuc => real().withDefault(const Constant(0))();
  DateTimeColumn get trainedAt => dateTime()();
  IntColumn get featuresCount => integer().withDefault(const Constant(0))();
}
