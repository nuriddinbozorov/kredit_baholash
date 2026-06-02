import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import '../../core/constants/app_constants.dart';

class SVMInference {
  final List<List<double>> _supportVectors;
  final List<double> _dualCoef;
  final double _intercept;
  final double _gamma;

  const SVMInference._({
    required List<List<double>> supportVectors,
    required List<double> dualCoef,
    required double intercept,
    required double gamma,
  })  : _supportVectors = supportVectors,
        _dualCoef = dualCoef,
        _intercept = intercept,
        _gamma = gamma;

  static Future<SVMInference> load() async {
    final raw = await rootBundle.loadString(AppConstants.svmModelPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;

    if (json['status'] == 'placeholder') {
      throw Exception('SVM model JSON is still a placeholder. Run ml_training first.');
    }

    final svList = (json['support_vectors'] as List).map((row) {
      return (row as List).map((e) => (e as num).toDouble()).toList();
    }).toList();

    final dcRaw = json['dual_coef'] as List;
    final dualCoef = (dcRaw[0] as List)
        .map((e) => (e as num).toDouble())
        .toList();

    final interceptRaw = (json['intercept'] as List);
    final intercept = (interceptRaw[0] as num).toDouble();

    final gamma = (json['gamma'] as num).toDouble();

    return SVMInference._(
      supportVectors: svList,
      dualCoef: dualCoef,
      intercept: intercept,
      gamma: gamma,
    );
  }

  double _rbfKernel(List<double> x, List<double> sv) {
    var sqDist = 0.0;
    for (var i = 0; i < x.length; i++) {
      final diff = x[i] - sv[i];
      sqDist += diff * diff;
    }
    return exp(-_gamma * sqDist);
  }

  static double _sigmoid(double x) => 1.0 / (1.0 + exp(-x));

  double predictProba(List<double> scaledFeatures) {
    var decision = _intercept;
    for (var i = 0; i < _supportVectors.length; i++) {
      decision += _dualCoef[i] * _rbfKernel(scaledFeatures, _supportVectors[i]);
    }
    return _sigmoid(decision);
  }
}
