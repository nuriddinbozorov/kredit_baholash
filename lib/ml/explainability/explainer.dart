// ignore_for_file: prefer_single_quotes
import '../../core/constants/app_constants.dart';
import '../../domain/entities/assessment.dart';
import '../inference/random_forest.dart';
import '../preprocessing/scaler.dart';

class RiskDecision {
  final double probability;
  final int score;
  final String category;
  final String decision;
  final double confidence;

  const RiskDecision({
    required this.probability,
    required this.score,
    required this.category,
    required this.decision,
    required this.confidence,
  });
}

class Explainer {
  final RandomForestInference _rf;
  final double _lowThreshold;
  final double _highThreshold;

  const Explainer({
    required RandomForestInference rf,
    double lowThreshold = AppConstants.defaultLowRiskThreshold,
    double highThreshold = AppConstants.defaultHighRiskThreshold,
  })  : _rf = rf,
        _lowThreshold = lowThreshold,
        _highThreshold = highThreshold;

  RiskDecision buildDecision(double probability) {
    final score = (probability * 100).round();
    final String category;
    final String decision;

    if (probability < _lowThreshold) {
      category = AppConstants.riskLow;
      decision = AppConstants.decisionApprove;
    } else if (probability < _highThreshold) {
      category = AppConstants.riskMedium;
      decision = AppConstants.decisionReview;
    } else {
      category = AppConstants.riskHigh;
      decision = AppConstants.decisionReject;
    }

    // Ishonch: chegaralardan uzoqlik darajasi
    final distToLow = (probability - _lowThreshold).abs();
    final distToHigh = (probability - _highThreshold).abs();
    final minDist = distToLow < distToHigh ? distToLow : distToHigh;
    final confidence = (0.5 + minDist * 2).clamp(0.5, 0.99);

    return RiskDecision(
      probability: probability,
      score: score,
      category: category,
      decision: decision,
      confidence: confidence,
    );
  }

  List<AssessmentFactor> buildFactors({
    required int assessmentId,
    required FeatureVector rawVector,
  }) {
    final importances = _rf.getFeatureImportances();
    final rawList = rawVector.toList();
    final featureNames = _rf.featureNames;

    final factors = <AssessmentFactor>[];
    var rank = 0;

    for (final entry in importances) {
      if (rank >= 7) break;
      final idx = featureNames.indexOf(entry.key);
      if (idx < 0) continue;

      final value = rawList[idx];
      final direction = _inferDirection(entry.key, value);

      factors.add(
        AssessmentFactor(
          assessmentId: assessmentId,
          factorName: entry.key,
          factorValue: value,
          impactWeight: entry.value,
          direction: direction,
        ),
      );
      rank++;
    }

    return factors;
  }

  String _inferDirection(String featureName, double value) {
    // Yuqori qiymat xavfni oshiradigan feature'lar
    const riskIncreasing = {
      'debt_to_income_ratio',
      'defaults_count',
      'late_payments_count',
      'max_delay_days',
      'existing_debt',
      'loan_to_income',
    };
    // Yuqori qiymat xavfni kamaytiradiganlar
    const riskDecreasing = {
      'current_credit_score',
      'monthly_income',
      'savings',
      'assets_value',
      'oldest_account_years',
      'employment_years',
    };

    if (riskIncreasing.contains(featureName)) {
      return value > 0 ? '+' : '-';
    }
    if (riskDecreasing.contains(featureName)) {
      return value > 0 ? '-' : '+';
    }
    return value > 0 ? '+' : '-';
  }

  List<Recommendation> buildRecommendations({
    required int assessmentId,
    required FeatureVector rawVector,
    required RiskDecision decision,
  }) {
    if (decision.category == AppConstants.riskLow) return [];

    final recs = <Recommendation>[];
    int priority = 1;

    void add(String text, String measure) {
      recs.add(Recommendation(
        assessmentId: assessmentId,
        recommendationText: text,
        mitigationMeasure: measure,
        priority: priority++,
      ));
    }

    final dti = rawVector.debtToIncomeRatio;
    final defaults = rawVector.defaultsCount;
    final latePayments = rawVector.latePaymentsCount;
    final creditScore = rawVector.currentCreditScore;
    final lti = rawVector.loanToIncome;
    final savings = rawVector.savings;
    final income = rawVector.monthlyIncome;
    final expenses = rawVector.monthlyExpenses;

    if (dti > 3.0) {
      add(
        "Qarz/daromad nisbati juda yuqori (${dti.toStringAsFixed(1)}x)",
        "Kredit summasini kamaytiring yoki mavjud qarzlarni to'lang",
      );
    } else if (dti > 1.5) {
      add(
        "Qarz/daromad nisbati yuqori (${dti.toStringAsFixed(1)}x)",
        "Kafil talab qiling yoki qo'shimcha garov so'rang",
      );
    }

    if (defaults > 0) {
      add(
        "Kredit tarixi: ${defaults.toInt().toInt()} ta to'lovsizlik holati mavjud",
        "Kreditni ta'minlash talab qiling yoki kredit limitini kamaytiring",
      );
    }

    if (latePayments > 3) {
      add(
        "Ko'p kechiktirilgan to'lovlar: ${latePayments.toInt()} ta",
        "Avvalgi kredit tarixini ko'rib chiqing va kafolat talab qiling",
      );
    }

    if (creditScore < 550) {
      add(
        "Kredit reytingi past: ${creditScore.toInt()}",
        "Minimal kredit shartnomasi bilan kredit reytingini yaxshilashni tavsiya eting",
      );
    }

    if (lti > 18) {
      add(
        "Kredit/daromad nisbati yuqori (${lti.toStringAsFixed(1)}x)",
        "Kredit summasini yoki muddatini qisqartiring",
      );
    }

    if (savings < income * 2) {
      add(
        "Jamg'arma kam: ${(savings / 1e6).toStringAsFixed(1)} mln so'm",
        "Boshlang'ich to'lov yoki garov so'rang",
      );
    }

    if (expenses > income * 0.75) {
      add(
        "Xarajatlar daromadning ${((expenses / income) * 100).toInt()}% ni tashkil etadi",
        "Kredit to'lovlarini xarajatlar ichiga qo'shib hisoblang",
      );
    }

    if (recs.isEmpty && decision.category == AppConstants.riskMedium) {
      add(
        "O'rtacha risk darajasi aniqlandi",
        "Qo'shimcha hujjatlar va qo'lda ko'rib chiqish tavsiya etiladi",
      );
    }

    return recs;
  }
}
