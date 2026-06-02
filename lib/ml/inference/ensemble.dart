import 'neural_network.dart';
import 'random_forest.dart';
import 'svm.dart';

class EnsembleResult {
  final double rfProba;
  final double svmProba;
  final double nnProba;
  final double ensembleProba;

  const EnsembleResult({
    required this.rfProba,
    required this.svmProba,
    required this.nnProba,
    required this.ensembleProba,
  });
}

class EnsembleInference {
  final RandomForestInference rf;
  final SVMInference svm;
  final NeuralNetworkInference nn;

  // Vaznlar (RF, SVM, NN): ROC-AUC ga mutanosib
  static const List<double> weights = [0.3318, 0.3321, 0.3361];

  const EnsembleInference({
    required this.rf,
    required this.svm,
    required this.nn,
  });

  static Future<EnsembleInference> load() async {
    final rfModel = await RandomForestInference.load();
    final svmModel = await SVMInference.load();
    final nnModel = await NeuralNetworkInference.load();
    return EnsembleInference(rf: rfModel, svm: svmModel, nn: nnModel);
  }

  EnsembleResult predict(List<double> scaledFeatures) {
    final rfP = rf.predictProba(scaledFeatures);
    final svmP = svm.predictProba(scaledFeatures);
    final nnP = nn.predictProba(scaledFeatures);

    final ensembleP = rfP * weights[0] + svmP * weights[1] + nnP * weights[2];

    return EnsembleResult(
      rfProba: rfP,
      svmProba: svmP,
      nnProba: nnP,
      ensembleProba: ensembleP,
    );
  }

  double predictSingle(String modelType, List<double> scaledFeatures) {
    return switch (modelType) {
      'rf' => rf.predictProba(scaledFeatures),
      'svm' => svm.predictProba(scaledFeatures),
      'nn' => nn.predictProba(scaledFeatures),
      _ => predict(scaledFeatures).ensembleProba,
    };
  }
}
