import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/responsive.dart';
import '../../../domain/entities/assessment.dart';
import '../../providers/database_provider.dart';

class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text(context.l10n.reportsTitle),
          bottom: TabBar(
            tabs: [
              Tab(text: context.l10n.modelStats),
              Tab(text: context.l10n.portfolio),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _ModelStatsTab(),
            _PortfolioTab(),
          ],
        ),
      ),
    );
  }
}

// ─── Model statistikasi ───────────────────────────────────────────────────────

class _ModelStatsTab extends ConsumerWidget {
  const _ModelStatsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metaAsync = ref.watch(assessmentRepositoryProvider);

    return FutureBuilder<List<ModelMetadata>>(
      future: metaAsync.getAllModelMetadata(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final metas = snap.data ?? [];
        if (metas.isEmpty) {
          return Center(child: Text(context.l10n.noData));
        }
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: EdgeInsets.all(context.pagePadding),
              children: [
                _MetricsBarChart(metas: metas),
                const SizedBox(height: 16),
                _MetricsTable(metas: metas),
                const SizedBox(height: 16),
                _FeatureImportanceCard(),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MetricsBarChart extends StatelessWidget {
  final List<ModelMetadata> metas;

  const _MetricsBarChart({required this.metas});

  @override
  Widget build(BuildContext context) {
    final metrics = ['accuracy', 'precision', 'recall', 'f1', 'roc_auc'];
    final colors = [AppColors.primary, AppColors.secondary, AppColors.riskMedium];

    double metricVal(ModelMetadata m, String metric) => switch (metric) {
      'accuracy' => m.accuracy,
      'precision' => m.precision,
      'recall' => m.recall,
      'f1' => m.f1,
      _ => m.rocAuc,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Metrikalar taqqoslash', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 1.05,
                  barGroups: metrics.asMap().entries.map((e) {
                    return BarChartGroupData(
                      x: e.key,
                      barRods: metas.asMap().entries.map((me) {
                        return BarChartRodData(
                          toY: metricVal(me.value, e.value),
                          color: colors[me.key % colors.length],
                          width: 10,
                          borderRadius: BorderRadius.circular(3),
                        );
                      }).toList(),
                    );
                  }).toList(),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (val, meta) {
                          const labels = ['Acc', 'Prec', 'Rec', 'F1', 'AUC'];
                          return Text(
                            labels[val.toInt()],
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 36,
                        getTitlesWidget: (val, meta) => Text(
                          val.toStringAsFixed(1),
                          style: const TextStyle(fontSize: 9),
                        ),
                      ),
                    ),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: true),
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: metas.asMap().entries.map((e) {
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Row(
                    children: [
                      Container(
                        width: 12, height: 12,
                        decoration: BoxDecoration(
                          color: colors[e.key % colors.length],
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(e.value.modelType.toUpperCase(), style: const TextStyle(fontSize: 11)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricsTable extends StatelessWidget {
  final List<ModelMetadata> metas;

  const _MetricsTable({required this.metas});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Metrikalar jadvali', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Table(
              border: TableBorder.all(color: AppColors.border, width: 0.5),
              children: [
                TableRow(
                  decoration: const BoxDecoration(color: AppColors.surfaceVariant),
                  children: ['Model', 'Accuracy', 'F1', 'ROC-AUC']
                      .map((h) => Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text(h, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                          ))
                      .toList(),
                ),
                ...metas.map((m) => TableRow(
                  children: [
                    Padding(padding: const EdgeInsets.all(8), child: Text(m.modelType.toUpperCase(), style: const TextStyle(fontSize: 12))),
                    Padding(padding: const EdgeInsets.all(8), child: Text('${(m.accuracy * 100).toStringAsFixed(1)}%', style: const TextStyle(fontSize: 12))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(m.f1.toStringAsFixed(3), style: const TextStyle(fontSize: 12))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(m.rocAuc.toStringAsFixed(3), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary))),
                  ],
                )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureImportanceCard extends StatelessWidget {
  const _FeatureImportanceCard();

  // RF dan olingan feature importance (model_metadata.json bilan mos)
  static const _features = [
    ('debt_to_income_ratio', 0.142),
    ('current_credit_score', 0.128),
    ('loan_to_income', 0.115),
    ('monthly_income', 0.098),
    ('existing_debt', 0.087),
    ('defaults_count', 0.076),
    ('savings', 0.068),
    ('max_delay_days', 0.062),
    ('employment_years', 0.055),
    ('late_payments_count', 0.048),
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Feature Importance (RF)', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text('Qarorga eng ko\'p ta\'sir qiluvchi omillar', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 16),
            SizedBox(
              height: 260,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 0.18,
                  barGroups: _features.asMap().entries.map((e) {
                    return BarChartGroupData(
                      x: e.key,
                      barRods: [
                        BarChartRodData(
                          toY: e.value.$2,
                          color: AppColors.primary,
                          width: 16,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ],
                    );
                  }).toList(),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 60,
                        getTitlesWidget: (val, meta) {
                          final name = _features[val.toInt()].$1
                              .replaceAll('_ratio', '')
                              .replaceAll('_score', '')
                              .replaceAll('_', '\n');
                          return Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(name, style: const TextStyle(fontSize: 8), textAlign: TextAlign.center),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (val, meta) => Text(
                          '${(val * 100).toStringAsFixed(0)}%',
                          style: const TextStyle(fontSize: 9),
                        ),
                      ),
                    ),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: true),
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Portfel analitika ────────────────────────────────────────────────────────

class _PortfolioTab extends ConsumerWidget {
  const _PortfolioTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(assessmentRepositoryProvider);

    return StreamBuilder<List<Assessment>>(
      stream: repo.watchAllAssessments(),
      builder: (context, snap) {
        final all = snap.data ?? [];
        final ensemble = all.where((a) => a.modelType == 'ensemble').toList();

        if (ensemble.isEmpty) {
          return Center(child: Text(context.l10n.noHistory));
        }

        final low = ensemble.where((a) => a.riskCategory == 'low').length;
        final medium = ensemble.where((a) => a.riskCategory == 'medium').length;
        final high = ensemble.where((a) => a.riskCategory == 'high').length;
        final total = ensemble.length;

        final avgRisk = ensemble.map((a) => a.riskProbability).reduce((a, b) => a + b) / total;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: EdgeInsets.all(context.pagePadding),
              children: [
                _PortfolioSummary(low: low, medium: medium, high: high, total: total, avgRisk: avgRisk),
                const SizedBox(height: 16),
                _RiskTrendChart(assessments: ensemble),
                const SizedBox(height: 16),
                _RiskDistributionCard(low: low, medium: medium, high: high, total: total),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _PortfolioSummary extends StatelessWidget {
  final int low, medium, high, total;
  final double avgRisk;

  const _PortfolioSummary({
    required this.low,
    required this.medium,
    required this.high,
    required this.total,
    required this.avgRisk,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _MiniStat('Jami baholash', '$total', Icons.assessment_outlined, AppColors.primary),
        _MiniStat("O'rtacha risk", '${(avgRisk * 100).toStringAsFixed(1)}%', Icons.percent, AppColors.riskMedium),
        _MiniStat('Tasdiqlangan', '$low', Icons.check_circle_outline, AppColors.riskLow),
        _MiniStat('Rad etilgan', '$high', Icons.cancel_outlined, AppColors.riskHigh),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String title, value;
  final IconData icon;
  final Color color;

  const _MiniStat(this.title, this.value, this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: color, fontWeight: FontWeight.w700)),
            Text(title, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _RiskTrendChart extends StatelessWidget {
  final List<Assessment> assessments;

  const _RiskTrendChart({required this.assessments});

  @override
  Widget build(BuildContext context) {
    final sorted = [...assessments]..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    final spots = sorted.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.riskProbability * 100);
    }).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Risk trend (vaqt bo\'yicha)', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: LineChart(
                LineChartData(
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      color: AppColors.primary,
                      barWidth: 2,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppColors.primary.withAlpha(26),
                      ),
                    ),
                  ],
                  titlesData: FlTitlesData(
                    bottomTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 36,
                        getTitlesWidget: (val, meta) => Text(
                          '${val.toInt()}%',
                          style: const TextStyle(fontSize: 9),
                        ),
                      ),
                    ),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: true),
                  borderData: FlBorderData(show: false),
                  minY: 0,
                  maxY: 100,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RiskDistributionCard extends StatelessWidget {
  final int low, medium, high, total;

  const _RiskDistributionCard({
    required this.low,
    required this.medium,
    required this.high,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Risk taqsimoti', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            _Bar('Past risk', low, total, AppColors.riskLow),
            const SizedBox(height: 8),
            _Bar("O'rtacha risk", medium, total, AppColors.riskMedium),
            const SizedBox(height: 8),
            _Bar('Yuqori risk', high, total, AppColors.riskHigh),
          ],
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final String label;
  final int count;
  final int total;
  final Color color;

  const _Bar(this.label, this.count, this.total, this.color);

  @override
  Widget build(BuildContext context) {
    final ratio = total > 0 ? count / total : 0.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: Theme.of(context).textTheme.bodySmall)),
            Text(
              '$count (${AppFormatters.percent(ratio)})',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: ratio,
            backgroundColor: AppColors.border,
            color: color,
            minHeight: 10,
          ),
        ),
      ],
    );
  }
}
