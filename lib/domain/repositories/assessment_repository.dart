import '../entities/assessment.dart';
import '../entities/loan_application.dart';

abstract class AssessmentRepository {
  // Loan applications
  Future<int> createApplication(LoanApplication application);
  Future<LoanApplication?> getApplicationById(int id);
  Future<List<LoanApplication>> getApplicationsByClientId(int clientId);
  Stream<List<LoanApplication>> watchAllApplications();
  Future<void> updateApplicationStatus(int id, String status);

  // Assessments
  Future<int> saveAssessment(Assessment assessment);
  Future<Assessment?> getAssessmentById(int id);
  Future<List<Assessment>> getAssessmentsByApplicationId(int applicationId);
  Stream<List<Assessment>> watchAllAssessments();
  Stream<List<Assessment>> watchRecentAssessments(int limit);
  Future<int> countByCategory(String category);

  // Model metadata
  Future<void> saveModelMetadata(ModelMetadata metadata);
  Future<List<ModelMetadata>> getAllModelMetadata();
  Stream<List<ModelMetadata>> watchAllModelMetadata();
  Future<bool> hasModelMetadata();
}
