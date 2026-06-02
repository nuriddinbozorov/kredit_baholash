import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/model_metadata_table.dart';

part 'model_metadata_dao.g.dart';

@DriftAccessor(tables: [ModelMetadataTable])
class ModelMetadataDao extends DatabaseAccessor<AppDatabase>
    with _$ModelMetadataDaoMixin {
  ModelMetadataDao(super.db);

  Future<List<ModelMetadataTableData>> getAll() =>
      select(modelMetadataTable).get();

  Stream<List<ModelMetadataTableData>> watchAll() =>
      select(modelMetadataTable).watch();

  Future<ModelMetadataTableData?> getByModelType(String modelType) =>
      (select(modelMetadataTable)
        ..where((t) => t.modelType.equals(modelType)))
          .getSingleOrNull();

  Future<int> upsert(ModelMetadataTableCompanion companion) =>
      into(modelMetadataTable).insertOnConflictUpdate(companion);

  Future<bool> hasData() async {
    final countExp = modelMetadataTable.id.count();
    final query = selectOnly(modelMetadataTable)..addColumns([countExp]);
    final row = await query.getSingle();
    return (row.read(countExp) ?? 0) > 0;
  }
}
