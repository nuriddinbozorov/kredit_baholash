import 'package:drift/drift.dart';

import '../../../../core/constants/app_constants.dart';
import '../app_database.dart';
import '../tables/assessment_factors_table.dart';
import '../tables/assessments_table.dart';
import '../tables/recommendations_table.dart';

part 'assessments_dao.g.dart';

@DriftAccessor(
  tables: [AssessmentsTable, AssessmentFactorsTable, RecommendationsTable],
)
class AssessmentsDao extends DatabaseAccessor<AppDatabase>
    with _$AssessmentsDaoMixin {
  AssessmentsDao(super.db);

  // Assessments
  Future<int> insertAssessment(AssessmentsTableCompanion companion) =>
      into(assessmentsTable).insert(companion);

  Future<List<AssessmentsTableData>> getByApplicationId(int applicationId) =>
      (select(assessmentsTable)
        ..where((t) => t.applicationId.equals(applicationId))
        ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Stream<List<AssessmentsTableData>> watchAll() =>
      (select(assessmentsTable)
        ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Stream<List<AssessmentsTableData>> watchRecent(int limit) =>
      (select(assessmentsTable)
        ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
        ..limit(limit))
          .watch();

  Future<AssessmentsTableData?> getById(int id) =>
      (select(assessmentsTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  /// Faqat ensemble baholashlarini sanaydi — har bir ariza bo'yicha bitta
  /// natija (RF/SVM/NN takror sanalmaydi), shunda portfel statistikasi aniq.
  Future<int> countByCategory(String category) async {
    final countExp = assessmentsTable.id.count();
    final query = selectOnly(assessmentsTable)
      ..addColumns([countExp])
      ..where(
        assessmentsTable.riskCategory.equals(category) &
            assessmentsTable.modelType.equals(AppConstants.modelEnsemble),
      );
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }

  // Assessment factors
  Future<void> insertFactors(
    List<AssessmentFactorsTableCompanion> factors,
  ) async {
    await batch((b) => b.insertAll(assessmentFactorsTable, factors));
  }

  Future<List<AssessmentFactorsTableData>> getFactors(int assessmentId) =>
      (select(assessmentFactorsTable)
        ..where((t) => t.assessmentId.equals(assessmentId))
        ..orderBy([(t) => OrderingTerm.desc(t.impactWeight)]))
          .get();

  // Recommendations
  Future<void> insertRecommendations(
    List<RecommendationsTableCompanion> recs,
  ) async {
    await batch((b) => b.insertAll(recommendationsTable, recs));
  }

  Future<List<RecommendationsTableData>> getRecommendations(
    int assessmentId,
  ) =>
      (select(recommendationsTable)
        ..where((t) => t.assessmentId.equals(assessmentId))
        ..orderBy([(t) => OrderingTerm.asc(t.priority)]))
          .get();
}
