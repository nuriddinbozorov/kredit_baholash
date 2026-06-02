import 'package:equatable/equatable.dart';

class AssessmentFactor extends Equatable {
  final int? id;
  final int assessmentId;
  final String factorName;
  final double factorValue;
  final double impactWeight;
  final String direction;

  const AssessmentFactor({
    this.id,
    required this.assessmentId,
    required this.factorName,
    required this.factorValue,
    required this.impactWeight,
    required this.direction,
  });

  @override
  List<Object?> get props => [
    id,
    assessmentId,
    factorName,
    factorValue,
    impactWeight,
    direction,
  ];
}

class Recommendation extends Equatable {
  final int? id;
  final int assessmentId;
  final String recommendationText;
  final String mitigationMeasure;
  final int priority;

  const Recommendation({
    this.id,
    required this.assessmentId,
    required this.recommendationText,
    required this.mitigationMeasure,
    required this.priority,
  });

  @override
  List<Object?> get props => [
    id,
    assessmentId,
    recommendationText,
    mitigationMeasure,
    priority,
  ];
}

class Assessment extends Equatable {
  final int? id;
  final int applicationId;
  final String modelType;
  final double riskProbability;
  final int riskScore;
  final String riskCategory;
  final String decision;
  final double confidence;
  final DateTime createdAt;
  final List<AssessmentFactor> factors;
  final List<Recommendation> recommendations;

  const Assessment({
    this.id,
    required this.applicationId,
    required this.modelType,
    required this.riskProbability,
    required this.riskScore,
    required this.riskCategory,
    required this.decision,
    required this.confidence,
    required this.createdAt,
    this.factors = const [],
    this.recommendations = const [],
  });

  @override
  List<Object?> get props => [
    id,
    applicationId,
    modelType,
    riskProbability,
    riskScore,
    riskCategory,
    decision,
    confidence,
  ];
}

class ModelMetadata extends Equatable {
  final int? id;
  final String modelType;
  final String version;
  final double accuracy;
  final double precision;
  final double recall;
  final double f1;
  final double rocAuc;
  final DateTime trainedAt;
  final int featuresCount;

  const ModelMetadata({
    this.id,
    required this.modelType,
    required this.version,
    required this.accuracy,
    required this.precision,
    required this.recall,
    required this.f1,
    required this.rocAuc,
    required this.trainedAt,
    required this.featuresCount,
  });

  @override
  List<Object?> get props => [id, modelType, version, accuracy, f1, rocAuc];
}
