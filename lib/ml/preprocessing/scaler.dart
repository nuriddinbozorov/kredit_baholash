import 'dart:convert';
import 'package:flutter/services.dart';
import '../../core/constants/app_constants.dart';

class FeatureVector {
  final double age;
  final double monthlyIncome;
  final double monthlyExpenses;
  final double existingDebt;
  final double savings;
  final double assetsValue;
  final double hasProperty;
  final double hasCar;
  final double debtToIncomeRatio;
  final double employmentYears;
  final double previousLoansCount;
  final double defaultsCount;
  final double latePaymentsCount;
  final double maxDelayDays;
  final double currentCreditScore;
  final double totalCreditUsed;
  final double oldestAccountYears;
  final double loanAmount;
  final double termMonths;
  final double loanToIncome;
  final double employmentStatusEncoded;
  final double educationEncoded;
  final double purposeEncoded;
  final double genderEncoded;
  final double maritalEncoded;

  const FeatureVector({
    required this.age,
    required this.monthlyIncome,
    required this.monthlyExpenses,
    required this.existingDebt,
    required this.savings,
    required this.assetsValue,
    required this.hasProperty,
    required this.hasCar,
    required this.debtToIncomeRatio,
    required this.employmentYears,
    required this.previousLoansCount,
    required this.defaultsCount,
    required this.latePaymentsCount,
    required this.maxDelayDays,
    required this.currentCreditScore,
    required this.totalCreditUsed,
    required this.oldestAccountYears,
    required this.loanAmount,
    required this.termMonths,
    required this.loanToIncome,
    required this.employmentStatusEncoded,
    required this.educationEncoded,
    required this.purposeEncoded,
    required this.genderEncoded,
    required this.maritalEncoded,
  });

  List<double> toList() => [
    age, monthlyIncome, monthlyExpenses, existingDebt, savings,
    assetsValue, hasProperty, hasCar, debtToIncomeRatio, employmentYears,
    previousLoansCount, defaultsCount, latePaymentsCount, maxDelayDays,
    currentCreditScore, totalCreditUsed, oldestAccountYears, loanAmount,
    termMonths, loanToIncome, employmentStatusEncoded, educationEncoded,
    purposeEncoded, genderEncoded, maritalEncoded,
  ];
}

// Kategorik encoder map'lari (Python bilan IDENTIK)
const Map<String, int> employmentStatusMap = {
  'unemployed': 0,
  'less_1_year': 1,
  '1_to_4_years': 2,
  '4_to_7_years': 3,
  'more_7_years': 4,
};

const Map<String, int> educationLevelMap = {
  'secondary': 0,
  'vocational': 1,
  'bachelor': 2,
  'master': 3,
  'phd': 4,
};

const Map<String, int> purposeMap = {
  'car': 0,
  'furniture': 1,
  'radio_tv': 2,
  'domestic_appliances': 3,
  'repairs': 4,
  'education': 5,
  'vacation': 6,
  'retraining': 7,
  'business': 8,
  'other': 9,
};

const Map<String, int> genderMap = {'male': 0, 'female': 1};

const Map<String, int> maritalStatusMap = {
  'single': 0,
  'married': 1,
  'divorced': 2,
  'widowed': 3,
};

class CreditScaler {
  final List<double> mean;
  final List<double> scale;
  final List<String> featureNames;

  const CreditScaler({
    required this.mean,
    required this.scale,
    required this.featureNames,
  });

  static Future<CreditScaler> load() async {
    final raw = await rootBundle.loadString(AppConstants.scalerPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return CreditScaler(
      mean: (json['mean'] as List).map((e) => (e as num).toDouble()).toList(),
      scale: (json['scale'] as List).map((e) => (e as num).toDouble()).toList(),
      featureNames: (json['feature_names'] as List).cast<String>(),
    );
  }

  List<double> transform(List<double> raw) {
    final scaled = List<double>.filled(raw.length, 0.0);
    for (var i = 0; i < raw.length; i++) {
      scaled[i] = (raw[i] - mean[i]) / scale[i];
    }
    return scaled;
  }

  List<double> transformVector(FeatureVector v) => transform(v.toList());

  static int encodeEmploymentStatus(String status) =>
      employmentStatusMap[status] ?? 0;

  static int encodeEducation(String level) => educationLevelMap[level] ?? 0;

  static int encodePurpose(String purpose) => purposeMap[purpose] ?? 9;

  static int encodeGender(String gender) => genderMap[gender] ?? 0;

  static int encodeMaritalStatus(String status) =>
      maritalStatusMap[status] ?? 0;

  static FeatureVector buildVector({
    required int age,
    required double monthlyIncome,
    required double monthlyExpenses,
    required double existingDebt,
    required double savings,
    required double assetsValue,
    required bool hasProperty,
    required bool hasCar,
    required double employmentYears,
    required int previousLoansCount,
    required int defaultsCount,
    required int latePaymentsCount,
    required int maxDelayDays,
    required int currentCreditScore,
    required double totalCreditUsed,
    required double oldestAccountYears,
    required double loanAmount,
    required int termMonths,
    required String employmentStatus,
    required String educationLevel,
    required String purpose,
    required String gender,
    required String maritalStatus,
  }) {
    final dti = monthlyIncome > 0 ? existingDebt / monthlyIncome : 0.0;
    final lti = monthlyIncome > 0 ? loanAmount / monthlyIncome : 0.0;

    return FeatureVector(
      age: age.toDouble(),
      monthlyIncome: monthlyIncome,
      monthlyExpenses: monthlyExpenses,
      existingDebt: existingDebt,
      savings: savings,
      assetsValue: assetsValue,
      hasProperty: hasProperty ? 1.0 : 0.0,
      hasCar: hasCar ? 1.0 : 0.0,
      debtToIncomeRatio: dti,
      employmentYears: employmentYears,
      previousLoansCount: previousLoansCount.toDouble(),
      defaultsCount: defaultsCount.toDouble(),
      latePaymentsCount: latePaymentsCount.toDouble(),
      maxDelayDays: maxDelayDays.toDouble(),
      currentCreditScore: currentCreditScore.toDouble(),
      totalCreditUsed: totalCreditUsed,
      oldestAccountYears: oldestAccountYears,
      loanAmount: loanAmount,
      termMonths: termMonths.toDouble(),
      loanToIncome: lti,
      employmentStatusEncoded: encodeEmploymentStatus(employmentStatus).toDouble(),
      educationEncoded: encodeEducation(educationLevel).toDouble(),
      purposeEncoded: encodePurpose(purpose).toDouble(),
      genderEncoded: encodeGender(gender).toDouble(),
      maritalEncoded: encodeMaritalStatus(maritalStatus).toDouble(),
    );
  }
}
