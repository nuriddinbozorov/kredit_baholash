import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/responsive.dart';
import '../../../domain/entities/assessment.dart';
import '../../providers/database_provider.dart';
import '../../widgets/app_button.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(assessmentRepositoryProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(context.l10n.history)),
      body: StreamBuilder<List<Assessment>>(
        stream: repo.watchAllAssessments(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final all = snap.data ?? [];
          final ensemble = all.where((a) => a.modelType == 'ensemble').toList();

          if (ensemble.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.history, size: 64, color: AppColors.textDisabled),
                  const SizedBox(height: 16),
                  Text(context.l10n.noHistory),
                  const SizedBox(height: 16),
                  AppButton(
                    label: context.l10n.newAssessment,
                    onPressed: () => context.push('/assessment/new'),
                  ),
                ],
              ),
            );
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView.separated(
            padding: EdgeInsets.symmetric(
              vertical: 8,
              horizontal: context.isWide ? context.pagePadding : 0,
            ),
            itemCount: ensemble.length,
            separatorBuilder: (context, idx) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final a = ensemble[i];
              final color = switch (a.riskCategory) {
                'low' => AppColors.riskLow,
                'high' => AppColors.riskHigh,
                _ => AppColors.riskMedium,
              };
              final icon = switch (a.riskCategory) {
                'low' => Icons.check_circle,
                'high' => Icons.cancel,
                _ => Icons.warning_amber,
              };

              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                leading: CircleAvatar(
                  backgroundColor: color.withAlpha(26),
                  child: Icon(icon, color: color, size: 20),
                ),
                title: Text(
                  'Ariza #${a.applicationId}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${(a.riskProbability * 100).toStringAsFixed(1)}% xavf · Ball: ${a.riskScore}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      AppFormatters.dateTime(a.createdAt),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textDisabled,
                      ),
                    ),
                  ],
                ),
                trailing: AppRiskBadge(category: a.riskCategory),
                onTap: () => context.push('/result/${a.id}'),
              );
            },
              ),
            ),
          );
        },
      ),
    );
  }
}
