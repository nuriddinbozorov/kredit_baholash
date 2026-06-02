// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Credit Assessment';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get clients => 'Clients';

  @override
  String get history => 'History';

  @override
  String get reports => 'Reports';

  @override
  String get settings => 'Settings';

  @override
  String get newAssessment => 'New Assessment';

  @override
  String get addClient => 'Add Client';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get assess => 'Assess';

  @override
  String get home => 'Home';

  @override
  String get riskLow => 'Low Risk';

  @override
  String get riskMedium => 'Medium Risk';

  @override
  String get riskHigh => 'High Risk';

  @override
  String get decisionApprove => 'APPROVAL RECOMMENDED';

  @override
  String get decisionReview => 'MANUAL REVIEW REQUIRED';

  @override
  String get decisionReject => 'REJECTION RECOMMENDED';

  @override
  String get totalClients => 'Clients';

  @override
  String get totalAssessments => 'Assessments';

  @override
  String get approved => 'Approved';

  @override
  String get rejected => 'Rejected';

  @override
  String get personalInfo => 'Personal Information';

  @override
  String get financialInfo => 'Financial Information';

  @override
  String get creditHistory => 'Credit History';

  @override
  String get loanTerms => 'Loan Terms';

  @override
  String get fullName => 'Full Name';

  @override
  String get birthDate => 'Date of Birth';

  @override
  String get gender => 'Gender';

  @override
  String get maritalStatus => 'Marital Status';

  @override
  String get dependents => 'Number of Dependents';

  @override
  String get education => 'Education Level';

  @override
  String get employmentStatus => 'Employment Status';

  @override
  String get employmentYears => 'Years of Employment';

  @override
  String get region => 'Region';

  @override
  String get phone => 'Phone';

  @override
  String get monthlyIncome => 'Monthly Income (sum)';

  @override
  String get monthlyExpenses => 'Monthly Expenses (sum)';

  @override
  String get existingDebt => 'Existing Debt (sum)';

  @override
  String get savings => 'Savings (sum)';

  @override
  String get assetsValue => 'Assets Value (sum)';

  @override
  String get hasProperty => 'Has Real Estate';

  @override
  String get hasCar => 'Has Car';

  @override
  String get previousLoans => 'Previous Loans Count';

  @override
  String get defaults => 'Default Count';

  @override
  String get latePayments => 'Late Payments';

  @override
  String get maxDelay => 'Max Delay (days)';

  @override
  String get creditScore => 'Credit Score (300–850)';

  @override
  String get totalCredit => 'Total Credit Used (sum)';

  @override
  String get oldestAccount => 'Oldest Account (years)';

  @override
  String get loanAmount => 'Loan Amount (sum)';

  @override
  String get loanTerm => 'Term (months)';

  @override
  String get purpose => 'Purpose';

  @override
  String get interestRate => 'Interest Rate (%)';

  @override
  String get riskLevel => 'Risk Level';

  @override
  String get riskScore => 'Risk Score';

  @override
  String get confidence => 'Confidence Level';

  @override
  String get factorsTitle => 'Decision Factors';

  @override
  String get recommendationsTitle => 'Recommendations';

  @override
  String get modelStats => 'Model Statistics';

  @override
  String get portfolio => 'Portfolio Analytics';

  @override
  String get metricsComparison => 'Metrics Comparison';

  @override
  String get riskThresholds => 'Risk Thresholds';

  @override
  String get defaultModel => 'Default Model';

  @override
  String get language => 'Language';

  @override
  String get aboutApp => 'About';

  @override
  String get logout => 'Logout';

  @override
  String get enterPin => 'Enter PIN';

  @override
  String get setupPin => 'Set up PIN';

  @override
  String get confirmPin => 'Confirm PIN';

  @override
  String get pinWrong => 'Wrong PIN. Try again';

  @override
  String get pdfReport => 'Download PDF Report';

  @override
  String get compareModels => 'Compare Models';

  @override
  String get modelComparison => 'Model Comparison';

  @override
  String get noData => 'No data available';

  @override
  String get noClients => 'No clients';

  @override
  String get noHistory => 'No assessments';

  @override
  String get loading => 'Loading...';

  @override
  String get error => 'Error';

  @override
  String get assessmentTitle => 'Credit Assessment';

  @override
  String get resultTitle => 'Assessment Result';

  @override
  String get clientDetailsTitle => 'Client Details';

  @override
  String get reportsTitle => 'Analytics & Reports';

  @override
  String get deleteConfirmTitle => 'Confirm Deletion';

  @override
  String get deleteConfirmMsg =>
      'Client and all related data will be permanently deleted.';

  @override
  String get confirmText => 'Confirm';

  @override
  String get recentAssessments => 'Recent Assessments';

  @override
  String get viewAll => 'View All';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get riskDistribution => 'Risk Distribution';

  @override
  String get riskLowShort => 'Low Risk';

  @override
  String get riskMediumShort => 'Medium';

  @override
  String get riskHighShort => 'High Risk';

  @override
  String get searchHint => 'Search by name or phone...';

  @override
  String get notFound => 'No results found';

  @override
  String get newClient => 'New Client';

  @override
  String get editClient => 'Edit Client';

  @override
  String clientAge(int age) {
    return '$age years old';
  }

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get technicalInfo => 'Technical Info';

  @override
  String get riskScoreFull => 'Risk Score';

  @override
  String get riskDate => 'Date';

  @override
  String get riskModel => 'Model';

  @override
  String get ensemble => 'Ensemble Result';

  @override
  String get modelResults => 'Model Results';

  @override
  String get metricsTable => 'Metrics Table';

  @override
  String get featureImportanceTitle => 'Feature Importance (RF)';

  @override
  String get featureImportanceSubtitle =>
      'Factors most influencing the decision';

  @override
  String get riskTrend => 'Risk Trend (over time)';

  @override
  String get riskDistributionCard => 'Risk Distribution';

  @override
  String riskThresholdDesc(double low, double high) {
    return 'Low: 0 – $low · Medium: $low – $high · High: $high – 1.0';
  }

  @override
  String get lowMediumBorder => 'Low/Medium threshold';

  @override
  String get mediumHighBorder => 'Medium/High threshold';

  @override
  String get dataManagement => 'Data Management';

  @override
  String get dataManagementDesc => 'Reload demo data (if database is empty).';

  @override
  String get loadDemo => 'Load Demo Data';

  @override
  String get demoLoaded => 'Demo data loaded';

  @override
  String get appVersion => 'Version';

  @override
  String get appTechnology => 'Architecture';

  @override
  String get appDataset => 'Dataset';

  @override
  String get appOffline => 'Offline mode';

  @override
  String get fullyOffline => 'Fully offline';

  @override
  String get ensembleRecommended => 'Ensemble (Recommended)';
}
