import 'dart:convert';
import 'package:flutter/services.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/assessment.dart';

class ModelMetrics {
  final String modelType;
  final double accuracy;
  final double precision;
  final double recall;
  final double f1;
  final double rocAuc;
  final int featuresCount;

  const ModelMetrics({
    required this.modelType,
    required this.accuracy,
    required this.precision,
    required this.recall,
    required this.f1,
    required this.rocAuc,
    required this.featuresCount,
  });

  factory ModelMetrics.fromJson(Map<String, dynamic> j) => ModelMetrics(
    modelType: j['model_type'] as String,
    accuracy: (j['accuracy'] as num).toDouble(),
    precision: (j['precision'] as num).toDouble(),
    recall: (j['recall'] as num).toDouble(),
    f1: (j['f1'] as num).toDouble(),
    rocAuc: (j['roc_auc'] as num).toDouble(),
    featuresCount: (j['n_features'] as num).toInt(),
  );

  ModelMetadata toEntity() => ModelMetadata(
    modelType: modelType,
    version: '1.0.0',
    accuracy: accuracy,
    precision: precision,
    recall: recall,
    f1: f1,
    rocAuc: rocAuc,
    trainedAt: DateTime.now(),
    featuresCount: featuresCount,
  );
}

class MlModelLoader {
  static Future<List<ModelMetrics>> loadMetrics() async {
    final raw = await rootBundle.loadString(
      '${AppConstants.rfModelPath.substring(0, AppConstants.rfModelPath.lastIndexOf('/'))}/model_metadata.json',
    );
    final json = jsonDecode(raw) as Map<String, dynamic>;
    if (json['status'] == 'placeholder') return [];

    return (json['models'] as List)
        .map((m) => ModelMetrics.fromJson(m as Map<String, dynamic>))
        .toList();
  }

  static Future<Map<String, double>> loadFeatureImportances() async {
    final raw = await rootBundle.loadString(
      '${AppConstants.rfModelPath.substring(0, AppConstants.rfModelPath.lastIndexOf('/'))}/model_metadata.json',
    );
    final json = jsonDecode(raw) as Map<String, dynamic>;
    if (json['status'] == 'placeholder') return {};

    final fi = json['feature_importances'] as Map<String, dynamic>;
    return fi.map((k, v) => MapEntry(k, (v as num).toDouble()));
  }
}
