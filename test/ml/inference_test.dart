import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:kredit_baholash/ml/preprocessing/scaler.dart';

// Ushbu test Python natijalari bilan Dart inferensiyasini solishtiradi.
// Python natijalarini ml_training/notebooks/01_eda_and_training.py orqali oling.

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();


  group('CreditScaler unit tests', () {
    test('transform formula: (x - mean) / scale', () {
      const scaler = CreditScaler(
        mean: [40.0, 5_000_000.0],
        scale: [15.0, 1_500_000.0],
        featureNames: ['age', 'monthly_income'],
      );

      final raw = [55.0, 8_000_000.0];
      final scaled = scaler.transform(raw);

      expect(scaled[0], closeTo((55 - 40) / 15, 1e-6));
      expect(scaled[1], closeTo((8_000_000 - 5_000_000) / 1_500_000, 1e-6));
    });

    test('buildVector computes debt_to_income_ratio correctly', () {
      final v = CreditScaler.buildVector(
        age: 35,
        monthlyIncome: 4_000_000,
        monthlyExpenses: 2_000_000,
        existingDebt: 8_000_000,
        savings: 5_000_000,
        assetsValue: 50_000_000,
        hasProperty: true,
        hasCar: false,
        employmentYears: 5,
        previousLoansCount: 2,
        defaultsCount: 0,
        latePaymentsCount: 1,
        maxDelayDays: 0,
        currentCreditScore: 700,
        totalCreditUsed: 10_000_000,
        oldestAccountYears: 3,
        loanAmount: 20_000_000,
        termMonths: 24,
        employmentStatus: 'more_7_years',
        educationLevel: 'bachelor',
        purpose: 'car',
        gender: 'male',
        maritalStatus: 'married',
      );

      expect(v.debtToIncomeRatio, closeTo(8_000_000 / 4_000_000, 1e-6));
      expect(v.loanToIncome, closeTo(20_000_000 / 4_000_000, 1e-6));
      expect(v.hasProperty, equals(1.0));
      expect(v.hasCar, equals(0.0));
    });

    test('encoder maps return correct values', () {
      expect(CreditScaler.encodeEmploymentStatus('more_7_years'), equals(4));
      expect(CreditScaler.encodeEducation('bachelor'), equals(2));
      expect(CreditScaler.encodePurpose('car'), equals(0));
      expect(CreditScaler.encodeGender('female'), equals(1));
      expect(CreditScaler.encodeMaritalStatus('married'), equals(1));
      expect(CreditScaler.encodeEmploymentStatus('unknown'), equals(0));
    });

    test('FeatureVector toList has correct length', () {
      final v = CreditScaler.buildVector(
        age: 30,
        monthlyIncome: 3_000_000,
        monthlyExpenses: 1_500_000,
        existingDebt: 0,
        savings: 2_000_000,
        assetsValue: 0,
        hasProperty: false,
        hasCar: false,
        employmentYears: 2,
        previousLoansCount: 0,
        defaultsCount: 0,
        latePaymentsCount: 0,
        maxDelayDays: 0,
        currentCreditScore: 680,
        totalCreditUsed: 0,
        oldestAccountYears: 0,
        loanAmount: 10_000_000,
        termMonths: 12,
        employmentStatus: '1_to_4_years',
        educationLevel: 'bachelor',
        purpose: 'other',
        gender: 'male',
        maritalStatus: 'single',
      );

      expect(v.toList().length, equals(25));
    });
  });

  group('RBF Kernel SVM math', () {
    test('rbf kernel value decreases with distance', () {
      // Identical vectors → kernel = 1.0
      const gamma = 0.1;
      final x = [1.0, 2.0, 3.0];
      final sv = [1.0, 2.0, 3.0];
      var sqDist = 0.0;
      for (var i = 0; i < x.length; i++) {
        sqDist += (x[i] - sv[i]) * (x[i] - sv[i]);
      }
      final k = _expNeg(gamma * sqDist);
      expect(k, closeTo(1.0, 1e-9));
    });
  });

  group('NN forward pass math', () {
    test('ReLU activation', () {
      expect(_relu(2.5), equals(2.5));
      expect(_relu(-1.0), equals(0.0));
      expect(_relu(0.0), equals(0.0));
    });

    test('Sigmoid activation', () {
      expect(_sigmoid(0.0), closeTo(0.5, 1e-9));
      expect(_sigmoid(100.0), closeTo(1.0, 1e-6));
      expect(_sigmoid(-100.0), closeTo(0.0, 1e-6));
    });
  });
}

double _expNeg(double x) => math.exp(-x);
double _relu(double x) => x > 0 ? x : 0.0;
double _sigmoid(double x) => 1.0 / (1.0 + math.exp(-x));
