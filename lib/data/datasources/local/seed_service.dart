import 'package:flutter/services.dart';

import '../../../core/constants/app_constants.dart';
import '../../../domain/entities/assessment.dart';
import '../../../domain/entities/client.dart';
import '../../../domain/entities/credit_history.dart';
import '../../../domain/entities/financial_profile.dart';
import '../../../domain/entities/loan_application.dart';
import '../../../domain/repositories/assessment_repository.dart';
import '../../../domain/repositories/client_repository.dart';
import '../../../presentation/providers/ml_provider.dart';

/// Demo (seed) ma'lumotlarni yuklash xizmati.
///
/// Har bir mijoz uchun to'liq ML baholash ham yaratadi — shunda Dashboard,
/// Tarix, Hisobotlar (model statistikasi/portfel) va Taqqoslash ekranlari
/// barchasi real ma'lumot bilan to'ladi.
class SeedService {
  final ClientRepository _clientRepo;
  final AssessmentRepository _assessmentRepo;
  final AssessmentService _assessmentService;

  SeedService(
    this._clientRepo,
    this._assessmentRepo,
    this._assessmentService,
  );

  Future<void> seedIfEmpty() async {
    final count = await _clientRepo.count();
    if (count > 0) return;

    await _seedModelMetadata();
    await _loadAndAssessClients();
  }

  Future<void> _loadAndAssessClients() async {
    final csv = await rootBundle.loadString(AppConstants.seedDataPath);
    final lines = csv.trim().split('\n');
    if (lines.length < 2) return;

    final headers = lines[0].split(',').map((h) => h.trim()).toList();
    final now = DateTime.now();

    // So'nggi baholashlar turli sanada ko'rinishi uchun ortga suramiz.
    var dayOffset = lines.length;

    for (final line in lines.skip(1)) {
      final values = line.split(',');
      if (values.length < headers.length) continue;

      final map = <String, String>{};
      for (var i = 0; i < headers.length; i++) {
        map[headers[i]] = values[i].trim();
      }

      final createdAt = now.subtract(Duration(days: dayOffset, hours: dayOffset));
      dayOffset--;

      final client = Client(
        fullName: map['full_name'] ?? '',
        birthDate: DateTime.tryParse(map['birth_date'] ?? '') ?? DateTime(1990),
        gender: map['gender'] ?? 'male',
        maritalStatus: map['marital_status'] ?? 'single',
        dependentsCount: int.tryParse(map['dependents_count'] ?? '0') ?? 0,
        educationLevel: map['education_level'] ?? 'bachelor',
        employmentStatus: map['employment_status'] ?? 'less_1_year',
        employmentYears: double.tryParse(map['employment_years'] ?? '0') ?? 0,
        region: map['region'] ?? 'tashkent_city',
        phone: map['phone'] ?? '',
        createdAt: createdAt,
      );

      final profile = FinancialProfile(
        clientId: 0,
        monthlyIncome: double.tryParse(map['monthly_income'] ?? '0') ?? 0,
        monthlyExpenses: double.tryParse(map['monthly_expenses'] ?? '0') ?? 0,
        existingDebt: double.tryParse(map['existing_debt'] ?? '0') ?? 0,
        savings: double.tryParse(map['savings'] ?? '0') ?? 0,
        assetsValue: double.tryParse(map['assets_value'] ?? '0') ?? 0,
        hasProperty: (map['has_property'] ?? '0') == '1',
        hasCar: (map['has_car'] ?? '0') == '1',
        updatedAt: createdAt,
      );

      final history = CreditHistory(
        clientId: 0,
        previousLoansCount: int.tryParse(map['previous_loans_count'] ?? '0') ?? 0,
        defaultsCount: int.tryParse(map['defaults_count'] ?? '0') ?? 0,
        latePaymentsCount: int.tryParse(map['late_payments_count'] ?? '0') ?? 0,
        maxDelayDays: int.tryParse(map['max_delay_days'] ?? '0') ?? 0,
        currentCreditScore: int.tryParse(map['current_credit_score'] ?? '600') ?? 600,
        totalCreditUsed: double.tryParse(map['total_credit_used'] ?? '0') ?? 0,
        oldestAccountYears: double.tryParse(map['oldest_account_years'] ?? '0') ?? 0,
      );

      final application = LoanApplication(
        clientId: 0,
        amount: double.tryParse(map['loan_amount'] ?? '0') ?? 0,
        termMonths: int.tryParse(map['term_months'] ?? '12') ?? 12,
        purpose: map['purpose'] ?? 'other',
        interestRate: double.tryParse(map['interest_rate'] ?? '20') ?? 20,
        applicationDate: createdAt,
        status: AppConstants.statusPending,
      );

      // To'liq ML baholashni ishga tushiramiz — bu mijoz + profil + tarix +
      // ariza + 4 ta model baholashini (RF/SVM/NN/Ensemble) saqlaydi.
      await _assessmentService.assess(
        AssessmentInput(
          client: client,
          financialProfile: profile,
          creditHistory: history,
          application: application,
        ),
      );
    }
  }

  Future<void> _seedModelMetadata() async {
    final hasData = await _assessmentRepo.hasModelMetadata();
    if (hasData) return;

    final now = DateTime.now();
    final models = [
      ModelMetadata(
        modelType: AppConstants.modelRF,
        version: '1.0.0',
        accuracy: 0.9667,
        precision: 0.9931,
        recall: 0.9412,
        f1: 0.9664,
        rocAuc: 0.9954,
        trainedAt: now,
        featuresCount: 25,
      ),
      ModelMetadata(
        modelType: AppConstants.modelSVM,
        version: '1.0.0',
        accuracy: 0.9567,
        precision: 0.9795,
        recall: 0.9346,
        f1: 0.9565,
        rocAuc: 0.9955,
        trainedAt: now,
        featuresCount: 25,
      ),
      ModelMetadata(
        modelType: AppConstants.modelNN,
        version: '1.0.0',
        accuracy: 0.9700,
        precision: 1.0000,
        recall: 0.9412,
        f1: 0.9697,
        rocAuc: 0.9959,
        trainedAt: now,
        featuresCount: 25,
      ),
    ];

    for (final meta in models) {
      await _assessmentRepo.saveModelMetadata(meta);
    }
  }
}
