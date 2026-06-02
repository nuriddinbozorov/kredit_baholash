import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/responsive.dart';
import '../../../domain/entities/assessment.dart';
import '../../providers/database_provider.dart';

class ComparisonScreen extends ConsumerWidget {
  final int applicationId;

  const ComparisonScreen({super.key, required this.applicationId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(assessmentRepositoryProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(context.l10n.modelComparison)),
      body: FutureBuilder<List<Assessment>>(
        future: repo.getAssessmentsByApplicationId(applicationId),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final assessments = snap.data ?? [];
          if (assessments.isEmpty) {
            return const Center(child: Text('Ma\'lumot topilmadi'));
          }

          final models = assessments.where((a) => a.modelType != 'ensemble').toList();
          final ensemble = assessments.where((a) => a.modelType == 'ensemble').firstOrNull;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: EdgeInsets.all(context.pagePadding),
                children: [
                  _ComparisonTable(assessments: models),
                  const SizedBox(height: 16),
                  if (ensemble != null) _EnsembleCard(ensemble: ensemble),
                  const SizedBox(height: 16),
                  _ModelMetricsNote(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ComparisonTable extends StatelessWidget {
  final List<Assessment> assessments;

  const _ComparisonTable({required this.assessments});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Model natijalari', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            Table(
              border: TableBorder.all(color: AppColors.border, width: 0.5),
              columnWidths: const {
                0: FlexColumnWidth(2),
                1: FlexColumnWidth(2),
                2: FlexColumnWidth(2),
                3: FlexColumnWidth(3),
              },
              children: [
                TableRow(
                  decoration: const BoxDecoration(color: AppColors.surfaceVariant),
                  children: ['Model', 'Ehtimollik', 'Ball', 'Qaror']
                      .map((h) => Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text(
                              h,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ))
                      .toList(),
                ),
                ...assessments.map((a) {
                  final color = switch (a.riskCategory) {
                    'low' => AppColors.riskLow,
                    'high' => AppColors.riskHigh,
                    _ => AppColors.riskMedium,
                  };
                  return TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          a.modelType.toUpperCase(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          AppFormatters.percent(a.riskProbability),
                          style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 12),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text('${a.riskScore}', style: TextStyle(color: color, fontSize: 12)),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          _decisionLabel(a.decision),
                          style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _decisionLabel(String d) => switch (d) {
    'approve' => 'Tasdiqlash',
    'reject' => 'Rad etish',
    _ => "Ko'rib chiqish",
  };
}

class _EnsembleCard extends StatelessWidget {
  final Assessment ensemble;

  const _EnsembleCard({required this.ensemble});

  @override
  Widget build(BuildContext context) {
    final color = switch (ensemble.riskCategory) {
      'low' => AppColors.riskLow,
      'high' => AppColors.riskHigh,
      _ => AppColors.riskMedium,
    };

    return Card(
      color: color.withAlpha(13),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.hub_outlined, color: color, size: 20),
                const SizedBox(width: 8),
                Text('Ensemble natijasi', style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${(ensemble.riskProbability * 100).toStringAsFixed(1)}% risk ehtimoli',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Ishonch: ${AppFormatters.percent(ensemble.confidence)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _ModelMetricsNote extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Model metrikalari (o'qitish natijasi)", style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            const _MetricRow('Random Forest', '96.7%', '97.0%', '0.966', '0.995'),
            const _MetricRow('SVM (RBF)', '95.7%', '93.5%', '0.957', '0.996'),
            const _MetricRow('Neural Network', '97.0%', '94.1%', '0.970', '0.996'),
            const _MetricRow('Ensemble', '96.7%', '94.1%', '0.966', '0.996'),
            const SizedBox(height: 8),
            const Text('Ustunlar: Accuracy · Recall · F1 · ROC-AUC', style: TextStyle(fontSize: 11, color: AppColors.textDisabled)),
          ],
        ),
      ),
    );
  }
}

class _MetricRow extends StatelessWidget {
  final String model, accuracy, recall, f1, roc;

  const _MetricRow(this.model, this.accuracy, this.recall, this.f1, this.roc);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(model, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500))),
          Expanded(flex: 2, child: Text(accuracy, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 2, child: Text(recall, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 2, child: Text(f1, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 2, child: Text(roc, style: const TextStyle(fontSize: 12))),
        ],
      ),
    );
  }
}
