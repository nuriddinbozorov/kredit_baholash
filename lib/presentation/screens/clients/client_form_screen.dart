// ignore_for_file: prefer_single_quotes
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/validators.dart';
import '../../../domain/entities/client.dart';
import '../../../domain/entities/credit_history.dart';
import '../../../domain/entities/financial_profile.dart';
import '../../providers/clients_provider.dart';
import '../../providers/database_provider.dart';
import '../../widgets/app_button.dart';

class ClientFormScreen extends ConsumerStatefulWidget {
  final int? clientId;

  const ClientFormScreen({super.key, this.clientId});

  @override
  ConsumerState<ClientFormScreen> createState() => _ClientFormScreenState();
}

class _ClientFormScreenState extends ConsumerState<ClientFormScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _saving = false;

  // Personal
  final _nameCtrl = TextEditingController();
  DateTime _birthDate = DateTime(1990, 1, 1);
  String _gender = 'male';
  String _maritalStatus = 'single';
  final _dependentsCtrl = TextEditingController(text: '0');
  String _educationLevel = 'bachelor';
  String _employmentStatus = 'more_7_years';
  final _employmentYearsCtrl = TextEditingController(text: '5');
  String _region = 'tashkent_city';
  final _phoneCtrl = TextEditingController();

  // Financial
  final _incomeCtrl = TextEditingController();
  final _expensesCtrl = TextEditingController();
  final _debtCtrl = TextEditingController(text: '0');
  final _savingsCtrl = TextEditingController(text: '0');
  final _assetsCtrl = TextEditingController(text: '0');
  bool _hasProperty = false;
  bool _hasCar = false;

  // Credit history
  final _prevLoansCtrl = TextEditingController(text: '0');
  final _defaultsCtrl = TextEditingController(text: '0');
  final _latePayCtrl = TextEditingController(text: '0');
  final _maxDelayCtrl = TextEditingController(text: '0');
  final _creditScoreCtrl = TextEditingController(text: '650');
  final _totalCreditCtrl = TextEditingController(text: '0');
  final _oldestAccountCtrl = TextEditingController(text: '0');

  @override
  void dispose() {
    for (final c in [
      _nameCtrl, _dependentsCtrl, _employmentYearsCtrl, _phoneCtrl,
      _incomeCtrl, _expensesCtrl, _debtCtrl, _savingsCtrl, _assetsCtrl,
      _prevLoansCtrl, _defaultsCtrl, _latePayCtrl, _maxDelayCtrl,
      _creditScoreCtrl, _totalCreditCtrl, _oldestAccountCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthDate,
      firstDate: DateTime(1940),
      lastDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
    );
    if (picked != null) setState(() => _birthDate = picked);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    try {
      final now = DateTime.now();
      final client = Client(
        id: widget.clientId,
        fullName: _nameCtrl.text.trim(),
        birthDate: _birthDate,
        gender: _gender,
        maritalStatus: _maritalStatus,
        dependentsCount: int.tryParse(_dependentsCtrl.text) ?? 0,
        educationLevel: _educationLevel,
        employmentStatus: _employmentStatus,
        employmentYears: double.tryParse(_employmentYearsCtrl.text) ?? 0,
        region: _region,
        phone: _phoneCtrl.text.trim(),
        createdAt: now,
      );

      final profile = FinancialProfile(
        clientId: widget.clientId ?? 0,
        monthlyIncome: double.tryParse(_incomeCtrl.text.replaceAll(' ', '')) ?? 0,
        monthlyExpenses: double.tryParse(_expensesCtrl.text.replaceAll(' ', '')) ?? 0,
        existingDebt: double.tryParse(_debtCtrl.text.replaceAll(' ', '')) ?? 0,
        savings: double.tryParse(_savingsCtrl.text.replaceAll(' ', '')) ?? 0,
        assetsValue: double.tryParse(_assetsCtrl.text.replaceAll(' ', '')) ?? 0,
        hasProperty: _hasProperty,
        hasCar: _hasCar,
        updatedAt: now,
      );

      final history = CreditHistory(
        clientId: widget.clientId ?? 0,
        previousLoansCount: int.tryParse(_prevLoansCtrl.text) ?? 0,
        defaultsCount: int.tryParse(_defaultsCtrl.text) ?? 0,
        latePaymentsCount: int.tryParse(_latePayCtrl.text) ?? 0,
        maxDelayDays: int.tryParse(_maxDelayCtrl.text) ?? 0,
        currentCreditScore: int.tryParse(_creditScoreCtrl.text) ?? 650,
        totalCreditUsed:
            double.tryParse(_totalCreditCtrl.text.replaceAll(' ', '')) ?? 0,
        oldestAccountYears: double.tryParse(_oldestAccountCtrl.text) ?? 0,
      );

      final repo = ref.read(clientRepositoryProvider);
      await ref.read(clientFormProvider.notifier).save(
        client, profile, history, repo,
      );

      if (mounted) context.pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Xatolik: $e'), backgroundColor: AppColors.error),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(widget.clientId == null ? context.l10n.newClient : context.l10n.editClient),
      ),
      body: Form(
        key: _formKey,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: EdgeInsets.all(context.pagePadding),
              children: [
            const _SectionHeader('Shaxsiy ma\'lumotlar'),
            _buildTextField(_nameCtrl, 'To\'liq ism', validator: AppValidators.required),
            const SizedBox(height: 12),
            _DateField(
              label: 'Tug\'ilgan sana',
              date: _birthDate,
              onTap: _pickDate,
            ),
            const SizedBox(height: 12),
            _buildDropdown('Jinsi', _gender, AppConstants.genders, (v) => setState(() => _gender = v!)),
            const SizedBox(height: 12),
            _buildDropdown("Oilaviy holat", _maritalStatus, AppConstants.maritalStatuses, (v) => setState(() => _maritalStatus = v!)),
            const SizedBox(height: 12),
            _buildTextField(_dependentsCtrl, 'Qaram bolalar soni', keyboard: TextInputType.number, validator: AppValidators.nonNegativeInt),
            const SizedBox(height: 12),
            _buildDropdown("Ta'lim darajasi", _educationLevel, AppConstants.educationLevels, (v) => setState(() => _educationLevel = v!)),
            const SizedBox(height: 12),
            _buildDropdown('Ish holati', _employmentStatus, AppConstants.employmentStatuses, (v) => setState(() => _employmentStatus = v!)),
            const SizedBox(height: 12),
            _buildTextField(_employmentYearsCtrl, 'Ish tajribasi (yil)', keyboard: TextInputType.number, validator: AppValidators.positiveNumber),
            const SizedBox(height: 12),
            _buildDropdown('Hudud', _region, AppConstants.regions, (v) => setState(() => _region = v!)),
            const SizedBox(height: 12),
            _buildTextField(_phoneCtrl, 'Telefon', keyboard: TextInputType.phone, validator: AppValidators.phone),
            const SizedBox(height: 20),

            const _SectionHeader('Moliyaviy ma\'lumotlar'),
            _buildTextField(_incomeCtrl, 'Oylik daromad (so\'m)', keyboard: TextInputType.number, validator: AppValidators.positiveNumber),
            const SizedBox(height: 12),
            _buildTextField(_expensesCtrl, 'Oylik xarajat (so\'m)', keyboard: TextInputType.number, validator: AppValidators.positiveNumber),
            const SizedBox(height: 12),
            _buildTextField(_debtCtrl, 'Mavjud qarz (so\'m)', keyboard: TextInputType.number),
            const SizedBox(height: 12),
            _buildTextField(_savingsCtrl, 'Jamg\'arma (so\'m)', keyboard: TextInputType.number),
            const SizedBox(height: 12),
            _buildTextField(_assetsCtrl, 'Mulk qiymati (so\'m)', keyboard: TextInputType.number),
            const SizedBox(height: 12),
            SwitchListTile(
              value: _hasProperty,
              onChanged: (v) => setState(() => _hasProperty = v),
              title: Text(context.l10n.hasProperty),
              activeThumbColor: AppColors.primary,
              contentPadding: EdgeInsets.zero,
            ),
            SwitchListTile(
              value: _hasCar,
              onChanged: (v) => setState(() => _hasCar = v),
              title: Text(context.l10n.hasCar),
              activeThumbColor: AppColors.primary,
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 20),

            const _SectionHeader('Kredit tarixi'),
            _buildTextField(_prevLoansCtrl, 'Oldingi kreditlar soni', keyboard: TextInputType.number, validator: AppValidators.nonNegativeInt),
            const SizedBox(height: 12),
            _buildTextField(_defaultsCtrl, 'To\'lovsizlik holatlari', keyboard: TextInputType.number, validator: AppValidators.nonNegativeInt),
            const SizedBox(height: 12),
            _buildTextField(_latePayCtrl, 'Kechiktirilgan to\'lovlar', keyboard: TextInputType.number, validator: AppValidators.nonNegativeInt),
            const SizedBox(height: 12),
            _buildTextField(_maxDelayCtrl, 'Maksimal kechikish (kun)', keyboard: TextInputType.number, validator: AppValidators.nonNegativeInt),
            const SizedBox(height: 12),
            _buildTextField(_creditScoreCtrl, 'Kredit reytingi (300–850)', keyboard: TextInputType.number, validator: AppValidators.creditScore),
            const SizedBox(height: 12),
            _buildTextField(_totalCreditCtrl, 'Jami kredit (so\'m)', keyboard: TextInputType.number),
            const SizedBox(height: 12),
            _buildTextField(_oldestAccountCtrl, 'Eng eski hisob (yil)', keyboard: TextInputType.number),
            const SizedBox(height: 24),

            AppButton(label: 'Saqlash', loading: _saving, onPressed: _save),
            const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController ctrl,
    String label, {
    TextInputType keyboard = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: ctrl,
      keyboardType: keyboard,
      decoration: InputDecoration(labelText: label),
      validator: validator,
    );
  }

  Widget _buildDropdown(
    String label,
    String value,
    List<String> items,
    void Function(String?) onChanged,
  ) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      items: items
          .map((e) => DropdownMenuItem(
                value: e,
                child: Text(e.replaceAll('_', ' ')),
              ))
          .toList(),
      onChanged: onChanged,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  final String label;
  final DateTime date;
  final VoidCallback onTap;

  const _DateField({
    required this.label,
    required this.date,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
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
