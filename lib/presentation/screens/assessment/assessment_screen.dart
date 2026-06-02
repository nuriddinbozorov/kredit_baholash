// ignore_for_file: prefer_single_quotes
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/validators.dart';
import '../../../domain/entities/client.dart';
import '../../../domain/entities/credit_history.dart';
import '../../../domain/entities/financial_profile.dart';
import '../../../domain/entities/loan_application.dart';
import '../../providers/ml_provider.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/app_button.dart';

class AssessmentScreen extends ConsumerStatefulWidget {
  final int? clientId;

  const AssessmentScreen({super.key, this.clientId});

  @override
  ConsumerState<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends ConsumerState<AssessmentScreen> {
  final _pageController = PageController();
  int _step = 0;
  bool _assessing = false;

  // Step 1 — Shaxsiy
  final _nameCtrl = TextEditingController();
  DateTime _birthDate = DateTime(1990, 1, 1);
  String _gender = 'male';
  String _maritalStatus = 'single';
  final _dependentsCtrl = TextEditingController(text: '0');
  String _educationLevel = 'bachelor';
  String _employmentStatus = 'more_7_years';
  final _empYearsCtrl = TextEditingController(text: '5');
  String _region = 'tashkent_city';
  final _phoneCtrl = TextEditingController();

  // Step 2 — Moliyaviy
  final _incomeCtrl = TextEditingController();
  final _expensesCtrl = TextEditingController();
  final _debtCtrl = TextEditingController(text: '0');
  final _savingsCtrl = TextEditingController(text: '0');
  final _assetsCtrl = TextEditingController(text: '0');
  bool _hasProperty = false;
  bool _hasCar = false;

  // Step 3 — Kredit tarixi
  final _prevLoansCtrl = TextEditingController(text: '0');
  final _defaultsCtrl = TextEditingController(text: '0');
  final _latePayCtrl = TextEditingController(text: '0');
  final _maxDelayCtrl = TextEditingController(text: '0');
  final _creditScoreCtrl = TextEditingController(text: '650');
  final _totalCreditCtrl = TextEditingController(text: '0');
  final _oldestAccCtrl = TextEditingController(text: '0');

  // Step 4 — Kredit shartlari
  final _amountCtrl = TextEditingController();
  final _termCtrl = TextEditingController(text: '12');
  String _purpose = 'other';
  final _interestCtrl = TextEditingController(text: '20');

  final _formKeys = List.generate(4, (_) => GlobalKey<FormState>());

  List<String> _getSteps(BuildContext context) => [
    context.l10n.personalInfo,
    context.l10n.financialInfo,
    context.l10n.creditHistory,
    context.l10n.loanTerms,
  ];

  @override
  void dispose() {
    _pageController.dispose();
    for (final c in [
      _nameCtrl, _dependentsCtrl, _empYearsCtrl, _phoneCtrl,
      _incomeCtrl, _expensesCtrl, _debtCtrl, _savingsCtrl, _assetsCtrl,
      _prevLoansCtrl, _defaultsCtrl, _latePayCtrl, _maxDelayCtrl,
      _creditScoreCtrl, _totalCreditCtrl, _oldestAccCtrl,
      _amountCtrl, _termCtrl, _interestCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _goNext() {
    if (!_formKeys[_step].currentState!.validate()) return;
    if (_step < 3) {
      setState(() => _step++);
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _assess();
    }
  }

  void _goPrev() {
    if (_step > 0) {
      setState(() => _step--);
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _assess() async {
    setState(() => _assessing = true);
    try {
      final service = await ref.read(assessmentServiceProvider.future);
      await ref.read(settingsProvider.future);

      final now = DateTime.now();
      final client = Client(
        fullName: _nameCtrl.text.trim(),
        birthDate: _birthDate,
        gender: _gender,
        maritalStatus: _maritalStatus,
        dependentsCount: int.tryParse(_dependentsCtrl.text) ?? 0,
        educationLevel: _educationLevel,
        employmentStatus: _employmentStatus,
        employmentYears: double.tryParse(_empYearsCtrl.text) ?? 0,
        region: _region,
        phone: _phoneCtrl.text.trim(),
        createdAt: now,
      );

      final income = double.tryParse(_incomeCtrl.text.replaceAll(' ', '')) ?? 1;
      final profile = FinancialProfile(
        clientId: 0,
        monthlyIncome: income,
        monthlyExpenses: double.tryParse(_expensesCtrl.text.replaceAll(' ', '')) ?? 0,
        existingDebt: double.tryParse(_debtCtrl.text.replaceAll(' ', '')) ?? 0,
        savings: double.tryParse(_savingsCtrl.text.replaceAll(' ', '')) ?? 0,
        assetsValue: double.tryParse(_assetsCtrl.text.replaceAll(' ', '')) ?? 0,
        hasProperty: _hasProperty,
        hasCar: _hasCar,
        updatedAt: now,
      );

      final history = CreditHistory(
        clientId: 0,
        previousLoansCount: int.tryParse(_prevLoansCtrl.text) ?? 0,
        defaultsCount: int.tryParse(_defaultsCtrl.text) ?? 0,
        latePaymentsCount: int.tryParse(_latePayCtrl.text) ?? 0,
        maxDelayDays: int.tryParse(_maxDelayCtrl.text) ?? 0,
        currentCreditScore: int.tryParse(_creditScoreCtrl.text) ?? 650,
        totalCreditUsed: double.tryParse(_totalCreditCtrl.text.replaceAll(' ', '')) ?? 0,
        oldestAccountYears: double.tryParse(_oldestAccCtrl.text) ?? 0,
      );

      final application = LoanApplication(
        clientId: 0,
        amount: double.tryParse(_amountCtrl.text.replaceAll(' ', '')) ?? 0,
        termMonths: int.tryParse(_termCtrl.text) ?? 12,
        purpose: _purpose,
        interestRate: double.tryParse(_interestCtrl.text) ?? 20,
        applicationDate: now,
        status: AppConstants.statusPending,
      );

      final assessments = await service.assess(
        AssessmentInput(
          client: client,
          financialProfile: profile,
          creditHistory: history,
          application: application,
        ),
      );

      // Ensemble natijasini ko'rsatish
      final ensemble = assessments.firstWhere(
        (a) => a.modelType == AppConstants.modelEnsemble,
        orElse: () => assessments.first,
      );

      if (mounted) context.pushReplacement('/result/${ensemble.id}');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Xatolik: $e'), backgroundColor: AppColors.error),
        );
      }
    } finally {
      if (mounted) setState(() => _assessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(context.l10n.assessmentTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
        children: [
          _StepIndicator(steps: _getSteps(context), currentStep: _step),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _Step1Personal(
                  formKey: _formKeys[0],
                  nameCtrl: _nameCtrl,
                  birthDate: _birthDate,
                  gender: _gender,
                  maritalStatus: _maritalStatus,
                  dependentsCtrl: _dependentsCtrl,
                  educationLevel: _educationLevel,
                  employmentStatus: _employmentStatus,
                  empYearsCtrl: _empYearsCtrl,
                  region: _region,
                  phoneCtrl: _phoneCtrl,
                  onBirthDate: (d) => setState(() => _birthDate = d),
                  onGender: (v) => setState(() => _gender = v),
                  onMarital: (v) => setState(() => _maritalStatus = v),
                  onEdu: (v) => setState(() => _educationLevel = v),
                  onEmp: (v) => setState(() => _employmentStatus = v),
                  onRegion: (v) => setState(() => _region = v),
                ),
                _Step2Financial(
                  formKey: _formKeys[1],
                  incomeCtrl: _incomeCtrl,
                  expensesCtrl: _expensesCtrl,
                  debtCtrl: _debtCtrl,
                  savingsCtrl: _savingsCtrl,
                  assetsCtrl: _assetsCtrl,
                  hasProperty: _hasProperty,
                  hasCar: _hasCar,
                  onProperty: (v) => setState(() => _hasProperty = v),
                  onCar: (v) => setState(() => _hasCar = v),
                ),
                _Step3CreditHistory(
                  formKey: _formKeys[2],
                  prevLoansCtrl: _prevLoansCtrl,
                  defaultsCtrl: _defaultsCtrl,
                  latePayCtrl: _latePayCtrl,
                  maxDelayCtrl: _maxDelayCtrl,
                  creditScoreCtrl: _creditScoreCtrl,
                  totalCreditCtrl: _totalCreditCtrl,
                  oldestAccCtrl: _oldestAccCtrl,
                ),
                _Step4LoanTerms(
                  formKey: _formKeys[3],
                  amountCtrl: _amountCtrl,
                  termCtrl: _termCtrl,
                  purpose: _purpose,
                  interestCtrl: _interestCtrl,
                  onPurpose: (v) => setState(() => _purpose = v),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                if (_step > 0)
                  Expanded(
                    child: AppButton(
                      label: context.l10n.back,
                      outlined: true,
                      onPressed: _goPrev,
                    ),
                  ),
                if (_step > 0) const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: AppButton(
                    label: _step == 3 ? context.l10n.assess : context.l10n.next,
                    loading: _assessing,
                    icon: _step == 3 ? Icons.assessment_outlined : null,
                    onPressed: _goNext,
                  ),
                ),
              ],
            ),
          ),
        ],
          ),
        ),
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  final List<String> steps;
  final int currentStep;

  const _StepIndicator({required this.steps, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: steps.asMap().entries.map((e) {
          final i = e.key;
          final active = i == currentStep;
          final done = i < currentStep;
          return Expanded(
            child: Row(
              children: [
                Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: done
                            ? AppColors.primary
                            : active
                                ? AppColors.primary
                                : AppColors.border,
                      ),
                      child: Center(
                        child: done
                            ? const Icon(Icons.check, color: Colors.white, size: 16)
                            : Text(
                                '${i + 1}',
                                style: TextStyle(
                                  color: active ? Colors.white : AppColors.textDisabled,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      width: 68,
                      child: Text(
                        e.value,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          height: 1.1,
                          color: active
                              ? AppColors.primary
                              : AppColors.textDisabled,
                          fontWeight:
                              active ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
                if (i < steps.length - 1)
                  Expanded(
                    child: Container(
                      height: 2,
                      margin: const EdgeInsets.only(bottom: 16),
                      color: done ? AppColors.primary : AppColors.border,
                    ),
                  ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ─── Step widgets ──────────────────────────────────────────────────────────────

class _Step1Personal extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameCtrl, dependentsCtrl, empYearsCtrl, phoneCtrl;
  final DateTime birthDate;
  final String gender, maritalStatus, educationLevel, employmentStatus, region;
  final void Function(DateTime) onBirthDate;
  final void Function(String) onGender, onMarital, onEdu, onEmp, onRegion;

  const _Step1Personal({
    required this.formKey, required this.nameCtrl, required this.birthDate,
    required this.gender, required this.maritalStatus, required this.dependentsCtrl,
    required this.educationLevel, required this.employmentStatus,
    required this.empYearsCtrl, required this.region, required this.phoneCtrl,
    required this.onBirthDate, required this.onGender, required this.onMarital,
    required this.onEdu, required this.onEmp, required this.onRegion,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Field(nameCtrl, 'To\'liq ism', validator: AppValidators.required),
          const SizedBox(height: 12),
          _DatePicker(label: 'Tug\'ilgan sana', date: birthDate, onPick: onBirthDate),
          const SizedBox(height: 12),
          _Drop('Jinsi', gender, AppConstants.genders, onGender),
          const SizedBox(height: 12),
          _Drop("Oilaviy holat", maritalStatus, AppConstants.maritalStatuses, onMarital),
          const SizedBox(height: 12),
          _Field(dependentsCtrl, 'Qaram bolalar', keyboard: TextInputType.number, validator: AppValidators.nonNegativeInt),
          const SizedBox(height: 12),
          _Drop("Ta'lim", educationLevel, AppConstants.educationLevels, onEdu),
          const SizedBox(height: 12),
          _Drop('Ish holati', employmentStatus, AppConstants.employmentStatuses, onEmp),
          const SizedBox(height: 12),
          _Field(empYearsCtrl, 'Ish tajribasi (yil)', keyboard: TextInputType.number, validator: AppValidators.positiveNumber),
          const SizedBox(height: 12),
          _Drop('Hudud', region, AppConstants.regions, onRegion),
          const SizedBox(height: 12),
          _Field(phoneCtrl, 'Telefon', keyboard: TextInputType.phone, validator: AppValidators.phone),
        ],
      ),
    );
  }
}

class _Step2Financial extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController incomeCtrl, expensesCtrl, debtCtrl, savingsCtrl, assetsCtrl;
  final bool hasProperty, hasCar;
  final void Function(bool) onProperty, onCar;

  const _Step2Financial({
    required this.formKey, required this.incomeCtrl, required this.expensesCtrl,
    required this.debtCtrl, required this.savingsCtrl, required this.assetsCtrl,
    required this.hasProperty, required this.hasCar,
    required this.onProperty, required this.onCar,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Field(incomeCtrl, "Oylik daromad (so'm)", keyboard: TextInputType.number, validator: AppValidators.positiveNumber),
          const SizedBox(height: 12),
          _Field(expensesCtrl, "Oylik xarajat (so'm)", keyboard: TextInputType.number, validator: AppValidators.positiveNumber),
          const SizedBox(height: 12),
          _Field(debtCtrl, "Mavjud qarz (so'm)", keyboard: TextInputType.number),
          const SizedBox(height: 12),
          _Field(savingsCtrl, "Jamg'arma (so'm)", keyboard: TextInputType.number),
          const SizedBox(height: 12),
          _Field(assetsCtrl, "Mulk qiymati (so'm)", keyboard: TextInputType.number),
          const SizedBox(height: 8),
          SwitchListTile(
            value: hasProperty,
            onChanged: onProperty,
            title: Text(context.l10n.hasProperty),
            activeThumbColor: AppColors.primary,
            contentPadding: EdgeInsets.zero,
          ),
          SwitchListTile(
            value: hasCar,
            onChanged: onCar,
            title: Text(context.l10n.hasCar),
            activeThumbColor: AppColors.primary,
            contentPadding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}

class _Step3CreditHistory extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController prevLoansCtrl, defaultsCtrl, latePayCtrl,
      maxDelayCtrl, creditScoreCtrl, totalCreditCtrl, oldestAccCtrl;

  const _Step3CreditHistory({
    required this.formKey, required this.prevLoansCtrl, required this.defaultsCtrl,
    required this.latePayCtrl, required this.maxDelayCtrl, required this.creditScoreCtrl,
    required this.totalCreditCtrl, required this.oldestAccCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Field(prevLoansCtrl, 'Oldingi kreditlar soni', keyboard: TextInputType.number, validator: AppValidators.nonNegativeInt),
          const SizedBox(height: 12),
          _Field(defaultsCtrl, "To'lovsizlik holatlari", keyboard: TextInputType.number, validator: AppValidators.nonNegativeInt),
          const SizedBox(height: 12),
          _Field(latePayCtrl, "Kechiktirilgan to'lovlar", keyboard: TextInputType.number, validator: AppValidators.nonNegativeInt),
          const SizedBox(height: 12),
          _Field(maxDelayCtrl, 'Maks. kechikish (kun)', keyboard: TextInputType.number, validator: AppValidators.nonNegativeInt),
          const SizedBox(height: 12),
          _Field(creditScoreCtrl, 'Kredit reytingi (300–850)', keyboard: TextInputType.number, validator: AppValidators.creditScore),
          const SizedBox(height: 12),
          _Field(totalCreditCtrl, "Jami kredit (so'm)", keyboard: TextInputType.number),
          const SizedBox(height: 12),
          _Field(oldestAccCtrl, 'Eng eski hisob (yil)', keyboard: TextInputType.number),
        ],
      ),
    );
  }
}

class _Step4LoanTerms extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController amountCtrl, termCtrl, interestCtrl;
  final String purpose;
  final void Function(String) onPurpose;

  const _Step4LoanTerms({
    required this.formKey, required this.amountCtrl, required this.termCtrl,
    required this.purpose, required this.interestCtrl, required this.onPurpose,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Field(amountCtrl, "Kredit summasi (so'm)", keyboard: TextInputType.number, validator: AppValidators.positiveNumber),
          const SizedBox(height: 12),
          _Field(termCtrl, 'Muddat (oy)', keyboard: TextInputType.number, validator: AppValidators.positiveNumber),
          const SizedBox(height: 12),
          _Drop('Maqsad', purpose, AppConstants.loanPurposes, onPurpose),
          const SizedBox(height: 12),
          _Field(interestCtrl, 'Foiz stavkasi (%)', keyboard: TextInputType.number, validator: AppValidators.positiveNumber),
        ],
      ),
    );
  }
}

// ─── Helpers ───────────────────────────────────────────────────────────────────

class _Field extends StatelessWidget {
  final TextEditingController ctrl;
  final String label;
  final TextInputType keyboard;
  final String? Function(String?)? validator;

  const _Field(
    this.ctrl,
    this.label, {
    this.keyboard = TextInputType.text,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: ctrl,
      keyboardType: keyboard,
      decoration: InputDecoration(labelText: label),
      validator: validator,
    );
  }
}

class _Drop extends StatelessWidget {
  final String label;
  final String value;
  final List<String> items;
  final void Function(String) onChanged;

  const _Drop(this.label, this.value, this.items, this.onChanged);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      items: items
          .map((e) => DropdownMenuItem(
                value: e,
                child: Text(e.replaceAll('_', ' ')),
              ))
          .toList(),
      onChanged: (v) => onChanged(v!),
    );
  }
}

class _DatePicker extends StatelessWidget {
  final String label;
  final DateTime date;
  final void Function(DateTime) onPick;

  const _DatePicker({required this.label, required this.date, required this.onPick});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: date,
          firstDate: DateTime(1940),
          lastDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
        );
        if (picked != null) onPick(picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: const Icon(Icons.calendar_today_outlined, size: 18),
        ),
        child: Text(
          "${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}",
        ),
      ),
    );
  }
}
