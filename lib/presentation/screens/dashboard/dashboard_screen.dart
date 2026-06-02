import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/responsive.dart';
import '../../providers/dashboard_provider.dart';
import '../../widgets/app_button.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(dashboardStatsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            backgroundColor: AppColors.surface,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.appName,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  AppFormatters.date(DateTime.now()),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.add_circle_outline),
                color: AppColors.primary,
                onPressed: () => context.push('/assessment/new'),
                tooltip: context.l10n.newAssessment,
              ),
            ],
          ),
          statsAsync.when(
            data: (stats) => SliverToBoxAdapter(
              child: ResponsiveContainer(
                padding: EdgeInsets.all(context.pagePadding),
                child: Column(
                  children: [
                    _StatsGrid(stats: stats),
                    const SizedBox(height: 16),
                    _RiskPieChart(stats: stats),
                    const SizedBox(height: 16),
                    _QuickActions(),
                    const SizedBox(height: 16),
                    _RecentAssessments(stats: stats),
                  ],
                ),
              ),
            ),
            loading: () => const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => SliverFillRemaining(
              child: Center(child: Text('${context.l10n.error}: $e')),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  final DashboardStats stats;

  const _StatsGrid({required this.stats});

  @override
  Widget build(BuildContext context) {
    final cards = [
      AppStatCard(
        title: context.l10n.totalClients,
        value: stats.totalClients.toString(),
        icon: Icons.people_outline,
        color: AppColors.primary,
      ),
      AppStatCard(
        title: context.l10n.totalAssessments,
        value: stats.totalAssessments.toString(),
        icon: Icons.assessment_outlined,
        color: AppColors.secondary,
      ),
      AppStatCard(
        title: context.l10n.approved,
        value: stats.lowRisk.toString(),
        icon: Icons.check_circle_outline,
        color: AppColors.riskLow,
        subtitle: stats.totalAssessments > 0
            ? '${(stats.approvalRate * 100).toInt()}%'
            : null,
      ),
      AppStatCard(
        title: context.l10n.rejected,
        value: stats.highRisk.toString(),
        icon: Icons.cancel_outlined,
        color: AppColors.riskHigh,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        // Tor telefon: 1 ustun keng kartochka; aks holda 2; juda keng: 4.
        final int crossAxisCount;
        final double childAspectRatio;
        if (w < 400) {
          crossAxisCount = 1;
          childAspectRatio = 2.0;
        } else if (w < 700) {
          crossAxisCount = 2;
          childAspectRatio = 1.4;
        } else {
          crossAxisCount = 4;
          childAspectRatio = 1.3;
        }
        return GridView.count(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: childAspectRatio,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: cards,
        );
      },
    );
  }
}

class _RiskPieChart extends StatelessWidget {
  final DashboardStats stats;

  const _RiskPieChart({required this.stats});

  @override
  Widget build(BuildContext context) {
    final total = stats.totalAssessments;
    if (total == 0) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.riskDistribution,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: Row(
                children: [
                  Expanded(
                    child: PieChart(
                      PieChartData(
                        sections: [
                          PieChartSectionData(
                            value: stats.lowRisk.toDouble(),
                            color: AppColors.riskLow,
                            title:
                                '${(stats.lowRisk / total * 100).toInt()}%',
                            radius: 60,
                            titleStyle: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          PieChartSectionData(
                            value: stats.mediumRisk.toDouble(),
                            color: AppColors.riskMedium,
                            title:
                                '${(stats.mediumRisk / total * 100).toInt()}%',
                            radius: 60,
                            titleStyle: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          PieChartSectionData(
                            value: stats.highRisk.toDouble(),
                            color: AppColors.riskHigh,
                            title:
                                '${(stats.highRisk / total * 100).toInt()}%',
                            radius: 60,
                            titleStyle: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                        sectionsSpace: 2,
                        centerSpaceRadius: 30,
                      ),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Legend(color: AppColors.riskLow, label: context.l10n.riskLowShort, count: stats.lowRisk),
                      const SizedBox(height: 8),
                      _Legend(color: AppColors.riskMedium, label: context.l10n.riskMediumShort, count: stats.mediumRisk),
                      const SizedBox(height: 8),
                      _Legend(color: AppColors.riskHigh, label: context.l10n.riskHighShort, count: stats.highRisk),
                    ],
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

class _Legend extends StatelessWidget {
  final Color color;
  final String label;
  final int count;

  const _Legend({
    required this.color,
    required this.label,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text('$label: $count', style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _QuickActions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.quickActions,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            AppButton(
              label: context.l10n.newAssessment,
              icon: Icons.add_circle_outline,
              onPressed: () => context.push('/assessment/new'),
            ),
            const SizedBox(height: 8),
            AppButton(
              label: context.l10n.addClient,
              icon: Icons.person_add_outlined,
              outlined: true,
              onPressed: () => context.push('/clients/add'),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentAssessments extends StatelessWidget {
  final DashboardStats stats;

  const _RecentAssessments({required this.stats});

  @override
  Widget build(BuildContext context) {
    if (stats.recentAssessments.isEmpty) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  context.l10n.recentAssessments,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => context.go('/history'),
                  child: Text(context.l10n.viewAll),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...stats.recentAssessments.map(
              (a) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: _riskColor(a.riskCategory).withAlpha(26),
                  child: Icon(
                    _riskIcon(a.riskCategory),
                    color: _riskColor(a.riskCategory),
                    size: 20,
                  ),
                ),
                title: Text(
                  'Ariza #${a.applicationId} · ${a.modelType.toUpperCase()}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  '${(a.riskProbability * 100).toStringAsFixed(1)}% xavf · '
                  '${AppFormatters.dateTime(a.createdAt)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                trailing: AppRiskBadge(category: a.riskCategory),
                onTap: () => context.push('/result/${a.id}'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _riskColor(String cat) => switch (cat) {
    'low' => AppColors.riskLow,
    'high' => AppColors.riskHigh,
    _ => AppColors.riskMedium,
  };

  IconData _riskIcon(String cat) => switch (cat) {
    'low' => Icons.check_circle,
    'high' => Icons.cancel,
    _ => Icons.warning_amber,
  };
}
