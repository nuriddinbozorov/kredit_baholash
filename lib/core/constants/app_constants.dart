class AppConstants {
  AppConstants._();

  static const String appName = 'Kredit Baholash';
  static const String appVersion = '1.0.0';

  // Risk thresholds (overridable from Settings)
  static const double defaultLowRiskThreshold = 0.3;
  static const double defaultHighRiskThreshold = 0.6;

  // Risk categories
  static const String riskLow = 'low';
  static const String riskMedium = 'medium';
  static const String riskHigh = 'high';

  // Decisions
  static const String decisionApprove = 'approve';
  static const String decisionReview = 'review';
  static const String decisionReject = 'reject';

  // Model types
  static const String modelRF = 'rf';
  static const String modelSVM = 'svm';
  static const String modelNN = 'nn';
  static const String modelEnsemble = 'ensemble';

  // Asset paths
  static const String rfModelPath = 'assets/models/rf_model.json';
  static const String svmModelPath = 'assets/models/svm_model.json';
  static const String nnModelPath = 'assets/models/nn_model.json';
  static const String scalerPath = 'assets/models/scaler.json';
  static const String seedDataPath = 'assets/seed/demo_clients.csv';

  // SharedPreferences keys
  static const String keyPinHash = 'pin_hash';
  static const String keyLowThreshold = 'low_risk_threshold';
  static const String keyHighThreshold = 'high_risk_threshold';
  static const String keyDefaultModel = 'default_model';
  static const String keyLocale = 'locale';
  static const String keyIsFirstRun = 'is_first_run';

  // Application status values
  static const String statusPending = 'pending';
  static const String statusAssessed = 'assessed';
  static const String statusApproved = 'approved';
  static const String statusRejected = 'rejected';

  // Loan purposes
  static const List<String> loanPurposes = [
    'car',
    'furniture',
    'radio_tv',
    'domestic_appliances',
    'repairs',
    'education',
    'vacation',
    'retraining',
    'business',
    'other',
  ];

  // Employment statuses
  static const List<String> employmentStatuses = [
    'unemployed',
    'less_1_year',
    '1_to_4_years',
    '4_to_7_years',
    'more_7_years',
  ];

  // Education levels
  static const List<String> educationLevels = [
    'secondary',
    'vocational',
    'bachelor',
    'master',
    'phd',
  ];

  // Genders
  static const List<String> genders = ['male', 'female'];

  // Marital statuses
  static const List<String> maritalStatuses = [
    'single',
    'married',
    'divorced',
    'widowed',
  ];

  // Regions (Uzbekistan)
  static const List<String> regions = [
    'tashkent_city',
    'tashkent_region',
    'samarkand',
    'bukhara',
    'namangan',
    'andijan',
    'fergana',
    'kashkadarya',
    'surkhandarya',
    'jizzakh',
    'syrdarya',
    'navoi',
    'khorezm',
    'karakalpakstan',
  ];

  // Feature names (must match scaler.json order)
  static const List<String> featureNames = [
    'age',
    'monthly_income',
    'monthly_expenses',
    'existing_debt',
    'savings',
    'assets_value',
    'has_property',
    'has_car',
    'debt_to_income_ratio',
    'employment_years',
    'previous_loans_count',
    'defaults_count',
    'late_payments_count',
    'max_delay_days',
    'current_credit_score',
    'total_credit_used',
    'oldest_account_years',
    'loan_amount',
    'loan_term_months',
    'loan_to_income',
    'employment_status_encoded',
    'education_encoded',
    'purpose_encoded',
    'gender_encoded',
    'marital_encoded',
  ];
}
