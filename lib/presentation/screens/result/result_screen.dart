import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/pdf_generator.dart';
import '../../../core/utils/responsive.dart';
import '../../../domain/entities/assessment.dart';
import '../../providers/database_provider.dart';
import '../../widgets/app_button.dart';

final _assessmentProvider =
    FutureProvider.family<Assessment?, int>((ref, id) async {
  final repo = ref.watch(assessmentRepositoryProvider);
  return repo.getAssessmentById(id);
});

class ResultScreen extends ConsumerWidget {
  final int assessmentId;

  const ResultScreen({super.key, required this.assessmentId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(_assessmentProvider(assessmentId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(context.l10n.resultTitle),
        leading: IconButton(
          icon: const Icon(Icons.home_outlined),
          onPressed: () => context.go('/dashboard'),
        ),
      ),
      body: async.when(
        data: (assessment) {
          if (assessment == null) {
            return Center(child: Text(context.l10n.notFound));
          }
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
            padding: EdgeInsets.all(context.pagePadding),
            children: [
              _RiskGaugeCard(assessment: assessment),
              const SizedBox(height: 16),
              _DecisionCard(assessment: assessment),
              const SizedBox(height: 16),
              if (assessment.factors.isNotEmpty) ...[
                _FactorsCard(factors: assessment.factors),
                const SizedBox(height: 16),
              ],
              if (assessment.recommendations.isNotEmpty) ...[
                _RecommendationsCard(recommendations: assessment.recommendations),
                const SizedBox(height: 16),
              ],
              _MetaCard(assessment: assessment),
              const SizedBox(height: 16),
              AppButton(
                label: context.l10n.pdfReport,
                outlined: true,
                icon: Icons.picture_as_pdf_outlined,
                onPressed: () async {
                  final repo = ref.read(assessmentRepositoryProvider);
                  final app = await repo.getApplicationById(assessment.applicationId);
                  await PdfGenerator.generateAssessmentReport(
                    assessment: assessment,
                    client: null,
                    profile: null,
                    application: app,
                  );
                },
              ),
              const SizedBox(height: 12),
              AppButton(
                label: context.l10n.compareModels,
                outlined: true,
                icon: Icons.compare_arrows,
                onPressed: () =>
                    context.push('/comparison/${assessment.applicationId}'),
              ),
              const SizedBox(height: 12),
              AppButton(
                label: context.l10n.home,
                outlined: false,
                icon: Icons.home,
                onPressed: () => context.go('/dashboard'),
              ),
              const SizedBox(height: 24),
            ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('${context.l10n.error}: $e')),
      ),
    );
  }
}

class _RiskGaugeCard extends StatelessWidget {
  final Assessment assessment;

  const _RiskGaugeCard({required this.assessment});

  Color get _riskColor => switch (assessment.riskCategory) {
    'low' => AppColors.riskLow,
    'high' => AppColors.riskHigh,
    _ => AppColors.riskMedium,
  };

  @override
  Widget build(BuildContext context) {
    final prob = assessment.riskProbability;
    final score = assessment.riskScore;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              context.l10n.riskLevel,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 160,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      startDegreeOffset: 180,
                      sections: [
                        PieChartSectionData(
                          value: prob * 100,
                          color: _riskColor,
                          radius: 20,
                          showTitle: false,
                        ),
                        PieChartSectionData(
                          value: (1 - prob) * 100,
                          color: AppColors.border,
                          radius: 20,
                          showTitle: false,
                        ),
                      ],
                      centerSpaceRadius: 60,
                      sectionsSpace: 0,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$score',
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          color: _riskColor,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        AppFormatters.percent(prob),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: _riskColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ScaleLabel('0', AppColors.riskLow),
                Spacer(),
                _ScaleLabel('50', AppColors.riskMedium),
                Spacer(),
                _ScaleLabel('100', AppColors.riskHigh),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ScaleLabel extends StatelessWidget {
  final String text;
  final Color color;

  const _ScaleLabel(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 11,
        color: color,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _DecisionCard extends StatelessWidget {
  final Assessment assessment;

  const _DecisionCard({required this.assessment});

  Color get _decisionColor => switch (assessment.decision) {
    'approve' => AppColors.riskLow,
    'reject' => AppColors.riskHigh,
    _ => AppColors.riskMedium,
  };

  IconData get _decisionIcon => switch (assessment.decision) {
    'approve' => Icons.check_circle_outline,
    'reject' => Icons.cancel_outlined,
    _ => Icons.pending_outlined,
  };

  String get _decisionLabel => switch (assessment.decision) {
    'approve' => 'TASDIQLASH TAVSIYA ETILADI',
    'reject' => 'RAD ETISH TAVSIYA ETILADI',
    _ => "QO'LDA KO'RIB CHIQISH",
  };

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: _decisionColor.withAlpha(26),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(_decisionIcon, color: _decisionColor, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _decisionLabel,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: _decisionColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Ishonch darajasi: ${AppFormatters.percent(assessment.confidence)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FactorsCard extends StatelessWidget {
  final List<AssessmentFactor> factors;

  const _FactorsCard({required this.factors});

  @override
  Widget build(BuildContext context) {
    final maxWeight = factors.map((f) => f.impactWeight).reduce(
      (a, b) => a > b ? a : b,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.factorsTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Random Forest feature importance asosida',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            ...factors.map((f) {
              final ratio = maxWeight > 0 ? f.impactWeight / maxWeight : 0.0;
              final isPositive = f.direction == '+';
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            _formatName(f.factorName),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                        Icon(
                          isPositive
                              ? Icons.arrow_upward
                              : Icons.arrow_downward,
                          size: 14,
                          color: isPositive
                              ? AppColors.riskHigh
                              : AppColors.riskLow,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${(f.impactWeight * 100).toStringAsFixed(1)}%',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: ratio,
                        backgroundColor: AppColors.border,
                        color: isPositive ? AppColors.riskHigh : AppColors.riskLow,
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  String _formatName(String name) {
    return name
        .replaceAll('_', ' ')
        .split(' ')
        .map((w) => w.isNotEmpty ? '${w[0].toUpperCase()}${w.substring(1)}' : w)
        .join(' ');
  }
}

class _RecommendationsCard extends StatelessWidget {
  final List<Recommendation> recommendations;

  const _RecommendationsCard({required this.recommendations});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.recommendationsTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            ...recommendations.map(
              (r) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: AppColors.warning.withAlpha(26),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${r.priority}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.warning,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            r.recommendationText,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            r.mitigationMeasure,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaCard extends StatelessWidget {
  final Assessment assessment;

  const _MetaCard({required this.assessment});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Texnik ma\'lumot', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            _Row('Model', assessment.modelType.toUpperCase()),
            _Row('Risk ehtimolligi', AppFormatters.percent(assessment.riskProbability)),
            _Row('Risk bali', '${assessment.riskScore} / 100'),
            _Row('Sanasi', AppFormatters.dateTime(assessment.createdAt)),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;

  const _Row(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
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
