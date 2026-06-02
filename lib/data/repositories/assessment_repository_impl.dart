import '../../domain/entities/assessment.dart';
import '../../domain/entities/loan_application.dart';
import '../../domain/repositories/assessment_repository.dart';
import '../datasources/local/app_database.dart';
import '../models/assessment_mapper.dart';

class AssessmentRepositoryImpl implements AssessmentRepository {
  final AppDatabase _db;

  AssessmentRepositoryImpl(this._db);

  @override
  Future<int> createApplication(LoanApplication application) =>
      _db.loanApplicationsDao.insert(loanApplicationToCompanion(application));

  @override
  Future<LoanApplication?> getApplicationById(int id) async {
    final row = await _db.loanApplicationsDao.getById(id);
    return row != null ? loanApplicationFromDb(row) : null;
  }

  @override
  Future<List<LoanApplication>> getApplicationsByClientId(int clientId) async {
    final rows = await _db.loanApplicationsDao.getByClientId(clientId);
    return rows.map(loanApplicationFromDb).toList();
  }

  @override
  Stream<List<LoanApplication>> watchAllApplications() =>
      _db.loanApplicationsDao.watchAll().map(
        (rows) => rows.map(loanApplicationFromDb).toList(),
      );

  @override
  Future<void> updateApplicationStatus(int id, String status) async {
    await _db.loanApplicationsDao.updateStatus(id, status);
  }

  @override
  Future<int> saveAssessment(Assessment assessment) async {
    final assessmentId = await _db.assessmentsDao.insertAssessment(
      assessmentToCompanion(assessment),
    );

    if (assessment.factors.isNotEmpty) {
      final companions = assessment.factors
          .map(
            (f) => assessmentFactorToCompanion(
              AssessmentFactor(
                assessmentId: assessmentId,
                factorName: f.factorName,
                factorValue: f.factorValue,
                impactWeight: f.impactWeight,
                direction: f.direction,
              ),
            ),
          )
          .toList();
      await _db.assessmentsDao.insertFactors(companions);
    }

    if (assessment.recommendations.isNotEmpty) {
      final companions = assessment.recommendations
          .map(
            (r) => recommendationToCompanion(
              Recommendation(
                assessmentId: assessmentId,
                recommendationText: r.recommendationText,
                mitigationMeasure: r.mitigationMeasure,
                priority: r.priority,
              ),
            ),
          )
          .toList();
      await _db.assessmentsDao.insertRecommendations(companions);
    }

    return assessmentId;
  }

  @override
  Future<Assessment?> getAssessmentById(int id) async {
    final row = await _db.assessmentsDao.getById(id);
    if (row == null) return null;
    final factorRows = await _db.assessmentsDao.getFactors(id);
    final recRows = await _db.assessmentsDao.getRecommendations(id);
    return assessmentFromDb(
      row,
      factors: factorRows.map(assessmentFactorFromDb).toList(),
      recommendations: recRows.map(recommendationFromDb).toList(),
    );
  }

  @override
  Future<List<Assessment>> getAssessmentsByApplicationId(
    int applicationId,
  ) async {
    final rows = await _db.assessmentsDao.getByApplicationId(applicationId);
    return Future.wait(
      rows.map((row) async {
        final factors = await _db.assessmentsDao.getFactors(row.id);
        final recs = await _db.assessmentsDao.getRecommendations(row.id);
        return assessmentFromDb(
          row,
          factors: factors.map(assessmentFactorFromDb).toList(),
          recommendations: recs.map(recommendationFromDb).toList(),
        );
      }),
    );
  }

  @override
  Stream<List<Assessment>> watchAllAssessments() =>
      _db.assessmentsDao.watchAll().map(
        (rows) => rows.map(assessmentFromDb).toList(),
      );

  @override
  Stream<List<Assessment>> watchRecentAssessments(int limit) =>
      _db.assessmentsDao.watchRecent(limit).map(
        (rows) => rows.map(assessmentFromDb).toList(),
      );

  @override
  Future<int> countByCategory(String category) =>
      _db.assessmentsDao.countByCategory(category);

  @override
  Future<void> saveModelMetadata(ModelMetadata metadata) async {
    await _db.modelMetadataDao.upsert(modelMetadataToCompanion(metadata));
  }

  @override
  Future<List<ModelMetadata>> getAllModelMetadata() async {
    final rows = await _db.modelMetadataDao.getAll();
    return rows.map(modelMetadataFromDb).toList();
  }

  @override
  Stream<List<ModelMetadata>> watchAllModelMetadata() =>
      _db.modelMetadataDao.watchAll().map(
        (rows) => rows.map(modelMetadataFromDb).toList(),
      );

  @override
  Future<bool> hasModelMetadata() => _db.modelMetadataDao.hasData();
}
