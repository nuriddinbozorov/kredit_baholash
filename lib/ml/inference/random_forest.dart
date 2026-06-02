import 'dart:convert';
import 'package:flutter/services.dart';
import '../../core/constants/app_constants.dart';

class _RFNode {
  final int featureIndex;
  final double threshold;
  final int left;
  final int right;
  final List<double>? classProbs;

  const _RFNode({
    required this.featureIndex,
    required this.threshold,
    required this.left,
    required this.right,
    required this.classProbs,
  });

  bool get isLeaf => featureIndex == -1;

  factory _RFNode.fromJson(Map<String, dynamic> j) => _RFNode(
    featureIndex: (j['feature_index'] as num).toInt(),
    threshold: (j['threshold'] as num).toDouble(),
    left: (j['left'] as num).toInt(),
    right: (j['right'] as num).toInt(),
    classProbs: j['class_probabilities'] != null
        ? (j['class_probabilities'] as List)
              .map((e) => (e as num).toDouble())
              .toList()
        : null,
  );
}

class RandomForestInference {
  final List<List<_RFNode>> _trees;
  final List<double> _featureImportances;
  final List<String> _featureNames;

  const RandomForestInference._({
    required List<List<_RFNode>> trees,
    required List<double> featureImportances,
    required List<String> featureNames,
  })  : _trees = trees,
        _featureImportances = featureImportances,
        _featureNames = featureNames;

  static Future<RandomForestInference> load() async {
    final raw = await rootBundle.loadString(AppConstants.rfModelPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;

    if (json['status'] == 'placeholder') {
      throw Exception('RF model JSON is still a placeholder. Run ml_training first.');
    }

    final trees = (json['trees'] as List).map((tree) {
      return (tree as List)
          .map((n) => _RFNode.fromJson(n as Map<String, dynamic>))
          .toList();
    }).toList();

    final fi = (json['feature_importances'] as List)
        .map((e) => (e as num).toDouble())
        .toList();

    final fn = (json['feature_names'] as List).cast<String>();

    return RandomForestInference._(
      trees: trees,
      featureImportances: fi,
      featureNames: fn,
    );
  }

  double predictProba(List<double> scaledFeatures) {
    var sum = 0.0;
    for (final tree in _trees) {
      sum += _traverseTree(tree, scaledFeatures);
    }
    return sum / _trees.length;
  }

  double _traverseTree(List<_RFNode> tree, List<double> x) {
    var nodeIdx = 0;
    while (true) {
      final node = tree[nodeIdx];
      if (node.isLeaf) {
        return node.classProbs![1];
      }
      if (x[node.featureIndex] <= node.threshold) {
        nodeIdx = node.left;
      } else {
        nodeIdx = node.right;
      }
    }
  }

  List<MapEntry<String, double>> getFeatureImportances() {
    final entries = <MapEntry<String, double>>[];
    for (var i = 0; i < _featureNames.length; i++) {
      entries.add(MapEntry(_featureNames[i], _featureImportances[i]));
    }
    entries.sort((a, b) => b.value.compareTo(a.value));
    return entries;
  }

  List<String> get featureNames => _featureNames;
  List<double> get featureImportances => _featureImportances;
}
