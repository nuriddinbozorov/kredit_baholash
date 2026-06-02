import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/responsive.dart';
import '../../providers/auth_provider.dart';
import '../../providers/database_provider.dart';
import '../../providers/locale_provider.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/app_button.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(settingsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(context.l10n.settings)),
      body: settingsAsync.when(
        data: (settings) => Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: EdgeInsets.all(context.pagePadding),
              children: [
                _RiskThresholdsCard(settings: settings, ref: ref),
                const SizedBox(height: 16),
                _DefaultModelCard(settings: settings, ref: ref),
                const SizedBox(height: 16),
                _LanguageCard(ref: ref),
                const SizedBox(height: 16),
                _DataManagementCard(ref: ref),
                const SizedBox(height: 16),
                _AppInfoCard(),
                const SizedBox(height: 16),
                AppButton(
                  label: context.l10n.logout,
                  outlined: true,
                  icon: Icons.logout,
                  onPressed: () async {
                    await ref.read(authProvider.notifier).logout();
                    if (context.mounted) context.go('/pin');
                  },
                ),
              ],
            ),
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Xatolik: $e')),
      ),
    );
  }
}

class _RiskThresholdsCard extends StatefulWidget {
  final AppSettings settings;
  final WidgetRef ref;

  const _RiskThresholdsCard({required this.settings, required this.ref});

  @override
  State<_RiskThresholdsCard> createState() => _RiskThresholdsCardState();
}

class _RiskThresholdsCardState extends State<_RiskThresholdsCard> {
  late double _low;
  late double _high;

  @override
  void initState() {
    super.initState();
    _low = widget.settings.lowRiskThreshold;
    _high = widget.settings.highRiskThreshold;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.riskThresholds, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              context.l10n.riskThresholdDesc(_low, _high),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            Text('${context.l10n.lowMediumBorder}: ${(_low * 100).toInt()}%'),
            Slider(
              value: _low,
              min: 0.1,
              max: 0.5,
              divisions: 8,
              label: '${(_low * 100).toInt()}%',
              activeColor: AppColors.riskLow,
              onChanged: (v) {
                if (v < _high) setState(() => _low = (v * 10).round() / 10);
              },
            ),
            Text('${context.l10n.mediumHighBorder}: ${(_high * 100).toInt()}%'),
            Slider(
              value: _high,
              min: 0.4,
              max: 0.9,
              divisions: 10,
              label: '${(_high * 100).toInt()}%',
              activeColor: AppColors.riskHigh,
              onChanged: (v) {
                if (v > _low) setState(() => _high = (v * 10).round() / 10);
              },
            ),
            const SizedBox(height: 8),
            AppButton(
              label: context.l10n.save,
              onPressed: () async {
                await widget.ref
                    .read(settingsProvider.notifier)
                    .updateThresholds(_low, _high);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(context.l10n.save)),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DefaultModelCard extends StatelessWidget {
  final AppSettings settings;
  final WidgetRef ref;

  const _DefaultModelCard({required this.settings, required this.ref});

  @override
  Widget build(BuildContext context) {
    final models = [
      (AppConstants.modelEnsemble, context.l10n.ensembleRecommended),
      (AppConstants.modelRF, 'Random Forest'),
      (AppConstants.modelSVM, 'SVM'),
      (AppConstants.modelNN, 'Neural Network'),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.defaultModel, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            RadioGroup<String>(
              groupValue: settings.defaultModel,
              onChanged: (v) async {
                if (v != null) {
                  await ref.read(settingsProvider.notifier).updateDefaultModel(v);
                }
              },
              child: Column(
                children: models.map((m) {
                  return RadioListTile<String>(
                    value: m.$1,
                    title: Text(m.$2),
                    contentPadding: EdgeInsets.zero,
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppInfoCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.aboutApp, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            _InfoRow(context.l10n.appName, AppConstants.appName),
            _InfoRow(context.l10n.appVersion, AppConstants.appVersion),
            const _InfoRow('ML modellar', 'RF · SVM · Neural Network'),
            _InfoRow(context.l10n.appDataset, '1500 rows (synthetic)'),
            _InfoRow(context.l10n.appTechnology, 'Flutter + Drift + Riverpod'),
            _InfoRow(context.l10n.appOffline, context.l10n.fullyOffline),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(label, style: Theme.of(context).textTheme.bodySmall),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Til tanlash ─────────────────────────────────────────────────────────────

class _LanguageCard extends StatelessWidget {
  final WidgetRef ref;

  const _LanguageCard({required this.ref});

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(localeProvider);
    final langs = [
      ('uz', "O'zbek"),
      ('ru', 'Русский'),
      ('en', 'English'),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.language, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: langs.map((l) {
                final selected = locale.languageCode == l.$1;
                return ChoiceChip(
                  label: Text(l.$2),
                  selected: selected,
                  selectedColor: AppColors.primary.withAlpha(26),
                  onSelected: (v) {
                    if (v) ref.read(localeProvider.notifier).setLocale(l.$1);
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Ma'lumot boshqaruvi ─────────────────────────────────────────────────────

class _DataManagementCard extends StatefulWidget {
  final WidgetRef ref;

  const _DataManagementCard({required this.ref});

  @override
  State<_DataManagementCard> createState() => _DataManagementCardState();
}

class _DataManagementCardState extends State<_DataManagementCard> {
  bool _loading = false;

  Future<void> _reloadSeed() async {
    setState(() => _loading = true);
    try {
      final seed = await widget.ref.read(seedServiceProvider.future);
      await seed.seedIfEmpty();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.demoLoaded)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Xatolik: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.dataManagement, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Text(
              context.l10n.dataManagementDesc,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            AppButton(
              label: context.l10n.loadDemo,
              outlined: true,
              icon: Icons.download_outlined,
              loading: _loading,
              onPressed: _reloadSeed,
            ),
          ],
        ),
      ),
    );
  }
}
