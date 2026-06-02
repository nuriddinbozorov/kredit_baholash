import 'package:drift/drift.dart';

import '../../domain/entities/assessment.dart';
import '../../domain/entities/loan_application.dart';
import '../datasources/local/app_database.dart';

LoanApplication loanApplicationFromDb(LoanApplicationsTableData row) =>
    LoanApplication(
      id: row.id,
      clientId: row.clientId,
      amount: row.amount,
      termMonths: row.termMonths,
      purpose: row.purpose,
      interestRate: row.interestRate,
      applicationDate: row.applicationDate,
      status: row.status,
    );

LoanApplicationsTableCompanion loanApplicationToCompanion(
  LoanApplication a,
) => LoanApplicationsTableCompanion(
  id: a.id != null ? Value(a.id!) : const Value.absent(),
  clientId: Value(a.clientId),
  amount: Value(a.amount),
  termMonths: Value(a.termMonths),
  purpose: Value(a.purpose),
  interestRate: Value(a.interestRate),
  applicationDate: Value(a.applicationDate),
  status: Value(a.status),
);

Assessment assessmentFromDb(
  AssessmentsTableData row, {
  List<AssessmentFactor> factors = const [],
  List<Recommendation> recommendations = const [],
}) => Assessment(
  id: row.id,
  applicationId: row.applicationId,
  modelType: row.modelType,
  riskProbability: row.riskProbability,
  riskScore: row.riskScore,
  riskCategory: row.riskCategory,
  decision: row.decision,
  confidence: row.confidence,
  createdAt: row.createdAt,
  factors: factors,
  recommendations: recommendations,
);

AssessmentsTableCompanion assessmentToCompanion(Assessment a) =>
    AssessmentsTableCompanion(
      id: a.id != null ? Value(a.id!) : const Value.absent(),
      applicationId: Value(a.applicationId),
      modelType: Value(a.modelType),
      riskProbability: Value(a.riskProbability),
      riskScore: Value(a.riskScore),
      riskCategory: Value(a.riskCategory),
      decision: Value(a.decision),
      confidence: Value(a.confidence),
      createdAt: Value(a.createdAt),
    );

AssessmentFactor assessmentFactorFromDb(AssessmentFactorsTableData row) =>
    AssessmentFactor(
      id: row.id,
      assessmentId: row.assessmentId,
      factorName: row.factorName,
      factorValue: row.factorValue,
      impactWeight: row.impactWeight,
      direction: row.direction,
    );

AssessmentFactorsTableCompanion assessmentFactorToCompanion(
  AssessmentFactor f,
) => AssessmentFactorsTableCompanion(
  id: f.id != null ? Value(f.id!) : const Value.absent(),
  assessmentId: Value(f.assessmentId),
  factorName: Value(f.factorName),
  factorValue: Value(f.factorValue),
  impactWeight: Value(f.impactWeight),
  direction: Value(f.direction),
);

Recommendation recommendationFromDb(RecommendationsTableData row) =>
    Recommendation(
      id: row.id,
      assessmentId: row.assessmentId,
      recommendationText: row.recommendationText,
      mitigationMeasure: row.mitigationMeasure,
      priority: row.priority,
    );

RecommendationsTableCompanion recommendationToCompanion(Recommendation r) =>
    RecommendationsTableCompanion(
      id: r.id != null ? Value(r.id!) : const Value.absent(),
      assessmentId: Value(r.assessmentId),
      recommendationText: Value(r.recommendationText),
      mitigationMeasure: Value(r.mitigationMeasure),
      priority: Value(r.priority),
    );

ModelMetadata modelMetadataFromDb(ModelMetadataTableData row) => ModelMetadata(
  id: row.id,
  modelType: row.modelType,
  version: row.version,
  accuracy: row.accuracy,
  precision: row.precision,
  recall: row.recall,
  f1: row.f1,
  rocAuc: row.rocAuc,
  trainedAt: row.trainedAt,
  featuresCount: row.featuresCount,
);

ModelMetadataTableCompanion modelMetadataToCompanion(ModelMetadata m) =>
    ModelMetadataTableCompanion(
      id: m.id != null ? Value(m.id!) : const Value.absent(),
      modelType: Value(m.modelType),
      version: Value(m.version),
      accuracy: Value(m.accuracy),
      precision: Value(m.precision),
      recall: Value(m.recall),
      f1: Value(m.f1),
      rocAuc: Value(m.rocAuc),
      trainedAt: Value(m.trainedAt),
      featuresCount: Value(m.featuresCount),
    );
