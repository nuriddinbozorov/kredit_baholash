import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import '../../core/constants/app_constants.dart';

class _Layer {
  final List<List<double>> weights;
  final List<double> biases;
  final String activation;

  const _Layer({
    required this.weights,
    required this.biases,
    required this.activation,
  });

  factory _Layer.fromJson(Map<String, dynamic> j) => _Layer(
    weights: (j['weights'] as List).map((row) {
      return (row as List).map((e) => (e as num).toDouble()).toList();
    }).toList(),
    biases: (j['biases'] as List)
        .map((e) => (e as num).toDouble())
        .toList(),
    activation: j['activation'] as String,
  );

  List<double> forward(List<double> x) {
    final out = List<double>.filled(biases.length, 0.0);
    for (var j = 0; j < biases.length; j++) {
      var sum = biases[j];
      for (var i = 0; i < x.length; i++) {
        sum += x[i] * weights[i][j];
      }
      out[j] = _activate(sum);
    }
    return out;
  }

  double _activate(double x) {
    return switch (activation) {
      'relu' => x > 0 ? x : 0.0,
      'sigmoid' => 1.0 / (1.0 + exp(-x)),
      'tanh' => (exp(x) - exp(-x)) / (exp(x) + exp(-x)),
      'logistic' => 1.0 / (1.0 + exp(-x)),
      _ => x,
    };
  }
}

class NeuralNetworkInference {
  final List<_Layer> _layers;

  const NeuralNetworkInference._(this._layers);

  static Future<NeuralNetworkInference> load() async {
    final raw = await rootBundle.loadString(AppConstants.nnModelPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;

    if (json['status'] == 'placeholder') {
      throw Exception('NN model JSON is still a placeholder. Run ml_training first.');
    }

    final layers = (json['layers'] as List)
        .map((l) => _Layer.fromJson(l as Map<String, dynamic>))
        .toList();

    return NeuralNetworkInference._(layers);
  }

  double predictProba(List<double> scaledFeatures) {
    var x = scaledFeatures;
    for (final layer in _layers) {
      x = layer.forward(x);
    }
    // Oxirgi qatlam: softmax yoki sigmoid
    // MLPClassifier ikki sinf uchun [p_false, p_true] chiqaradi
    if (x.length == 2) {
      final sum = x[0] + x[1];
      return sum > 0 ? x[1] / sum : x[1];
    }
    return x[0].clamp(0.0, 1.0);
  }

  List<double> predictProbaAll(List<double> scaledFeatures) {
    var x = scaledFeatures;
    for (final layer in _layers) {
      x = layer.forward(x);
    }
    if (x.length == 2) {
      final sum = x[0] + x[1];
      return sum > 0 ? [x[0] / sum, x[1] / sum] : x;
    }
    return [1 - x[0], x[0]];
  }
}
