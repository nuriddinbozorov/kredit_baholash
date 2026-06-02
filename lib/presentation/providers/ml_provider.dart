import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../domain/entities/assessment.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/credit_history.dart';
import '../../domain/entities/financial_profile.dart';
import '../../domain/entities/loan_application.dart';
import '../../domain/repositories/assessment_repository.dart';
import '../../domain/repositories/client_repository.dart';
import '../../ml/explainability/explainer.dart';
import '../../ml/inference/ensemble.dart';
import '../../ml/preprocessing/scaler.dart';
import 'database_provider.dart';
import 'settings_provider.dart';

final scalerProvider = FutureProvider<CreditScaler>((ref) async {
  return CreditScaler.load();
});

final ensembleProvider = FutureProvider<EnsembleInference>((ref) async {
  return EnsembleInference.load();
});

final explainerProvider = FutureProvider<Explainer>((ref) async {
  final ensemble = await ref.watch(ensembleProvider.future);
  final settings = await ref.watch(settingsProvider.future);
  return Explainer(
    rf: ensemble.rf,
    lowThreshold: settings.lowRiskThreshold,
    highThreshold: settings.highRiskThreshold,
  );
});

class AssessmentInput {
  final Client client;
  final FinancialProfile financialProfile;
  final CreditHistory creditHistory;
  final LoanApplication application;

  const AssessmentInput({
    required this.client,
    required this.financialProfile,
    required this.creditHistory,
    required this.application,
  });
}

class AssessmentService {
  final CreditScaler _scaler;
  final EnsembleInference _ensemble;
  final Explainer _explainer;
  final AssessmentRepository _repo;
  final ClientRepository _clientRepo;

  const AssessmentService({
    required CreditScaler scaler,
    required EnsembleInference ensemble,
    required Explainer explainer,
    required AssessmentRepository repo,
    required ClientRepository clientRepo,
  })  : _scaler = scaler,
        _ensemble = ensemble,
        _explainer = explainer,
        _repo = repo,
        _clientRepo = clientRepo;

  Future<List<Assessment>> assess(AssessmentInput input) async {
    // Avval klientni saqlash, haqiqiy clientId olish
    final clientId = await _clientRepo.create(input.client);

    // Moliyaviy profil va kredit tarixini haqiqiy clientId bilan saqlash
    await _clientRepo.saveFinancialProfile(
      input.financialProfile.copyWith(clientId: clientId),
    );
    await _clientRepo.saveCreditHistory(
      input.creditHistory.copyWith(clientId: clientId),
    );

    // Kredit arizasini haqiqiy clientId bilan yaratish
    final application = input.application.copyWith(clientId: clientId);
    final appId = await _repo.createApplication(application);

    final rawVector = CreditScaler.buildVector(
      age: input.client.age,
      monthlyIncome: input.financialProfile.monthlyIncome,
      monthlyExpenses: input.financialProfile.monthlyExpenses,
      existingDebt: input.financialProfile.existingDebt,
      savings: input.financialProfile.savings,
      assetsValue: input.financialProfile.assetsValue,
      hasProperty: input.financialProfile.hasProperty,
      hasCar: input.financialProfile.hasCar,
      employmentYears: input.client.employmentYears,
      previousLoansCount: input.creditHistory.previousLoansCount,
      defaultsCount: input.creditHistory.defaultsCount,
      latePaymentsCount: input.creditHistory.latePaymentsCount,
      maxDelayDays: input.creditHistory.maxDelayDays,
      currentCreditScore: input.creditHistory.currentCreditScore,
      totalCreditUsed: input.creditHistory.totalCreditUsed,
      oldestAccountYears: input.creditHistory.oldestAccountYears,
      loanAmount: input.application.amount,
      termMonths: input.application.termMonths,
      employmentStatus: input.client.employmentStatus,
      educationLevel: input.client.educationLevel,
      purpose: input.application.purpose,
      gender: input.client.gender,
      maritalStatus: input.client.maritalStatus,
    );

    final scaled = _scaler.transformVector(rawVector);
    final ensembleResult = _ensemble.predict(scaled);

    final assessments = <Assessment>[];
    final now = DateTime.now();

    // Har 3 model + ensemble uchun assessment saqlash
    final modelResults = <String, double>{
      AppConstants.modelRF: ensembleResult.rfProba,
      AppConstants.modelSVM: ensembleResult.svmProba,
      AppConstants.modelNN: ensembleResult.nnProba,
      AppConstants.modelEnsemble: ensembleResult.ensembleProba,
    };

    for (final entry in modelResults.entries) {
      final dec = _explainer.buildDecision(entry.value);

      final factors = entry.key == AppConstants.modelEnsemble
          ? _explainer.buildFactors(assessmentId: 0, rawVector: rawVector)
          : <AssessmentFactor>[];

      final recs = entry.key == AppConstants.modelEnsemble
          ? _explainer.buildRecommendations(
              assessmentId: 0,
              rawVector: rawVector,
              decision: dec,
            )
          : <Recommendation>[];

      final assessment = Assessment(
        applicationId: appId,
        modelType: entry.key,
        riskProbability: dec.probability,
        riskScore: dec.score,
        riskCategory: dec.category,
        decision: dec.decision,
        confidence: dec.confidence,
        createdAt: now,
        factors: factors,
        recommendations: recs,
      );

      final savedId = await _repo.saveAssessment(assessment);
      assessments.add(Assessment(
        id: savedId,
        applicationId: appId,
        modelType: entry.key,
        riskProbability: dec.probability,
        riskScore: dec.score,
        riskCategory: dec.category,
        decision: dec.decision,
        confidence: dec.confidence,
        createdAt: now,
        factors: factors,
        recommendations: recs,
      ));
    }

    await _repo.updateApplicationStatus(appId, AppConstants.statusAssessed);
    return assessments;
  }
}

final assessmentServiceProvider = FutureProvider<AssessmentService>((ref) async {
  final scaler = await ref.watch(scalerProvider.future);
  final ensemble = await ref.watch(ensembleProvider.future);
  final explainer = await ref.watch(explainerProvider.future);
  final repo = ref.watch(assessmentRepositoryProvider);
  final clientRepo = ref.watch(clientRepositoryProvider);
  return AssessmentService(
    scaler: scaler,
    ensemble: ensemble,
    explainer: explainer,
    repo: repo,
    clientRepo: clientRepo,
  );
});
