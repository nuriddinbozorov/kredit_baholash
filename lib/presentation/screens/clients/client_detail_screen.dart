import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/responsive.dart';
import '../../providers/clients_provider.dart';
import '../../providers/database_provider.dart';

class ClientDetailScreen extends ConsumerWidget {
  final int clientId;

  const ClientDetailScreen({super.key, required this.clientId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clientAsync = ref.watch(clientDetailProvider(clientId));
    final profileAsync = ref.watch(financialProfileProvider(clientId));
    final historyAsync = ref.watch(creditHistoryProvider(clientId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(context.l10n.clientDetailsTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push('/clients/$clientId/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppColors.error),
            onPressed: () => _confirmDelete(context, ref),
          ),
        ],
      ),
      body: clientAsync.when(
        data: (client) {
          if (client == null) {
            return const Center(child: Text('Mijoz topilmadi'));
          }
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: EdgeInsets.all(context.pagePadding),
                children: [
              // Header karta
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: AppColors.primary.withAlpha(26),
                        child: Text(
                          client.fullName[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              client.fullName,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${client.age} yosh · ${client.gender == "male" ? "Erkak" : "Ayol"}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            Text(
                              client.phone,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Shaxsiy
              _InfoCard(
                title: 'Shaxsiy ma\'lumotlar',
                rows: [
                  _Row('Tug\'ilgan sana', AppFormatters.date(client.birthDate)),
                  _Row('Oilaviy holat', client.maritalStatus.replaceAll('_', ' ')),
                  _Row('Qaram bolalar', client.dependentsCount.toString()),
                  _Row('Ta\'lim', client.educationLevel.replaceAll('_', ' ')),
                  _Row('Ish holati', client.employmentStatus.replaceAll('_', ' ')),
                  _Row('Ish tajribasi', '${client.employmentYears.toStringAsFixed(1)} yil'),
                  _Row('Hudud', client.region.replaceAll('_', ' ')),
                  _Row("Ro'yxatdan o'tgan", AppFormatters.date(client.createdAt)),
                ],
              ),
              const SizedBox(height: 12),

              // Moliyaviy
              profileAsync.when(
                data: (profile) => profile != null
                    ? _InfoCard(
                        title: 'Moliyaviy ma\'lumotlar',
                        rows: [
                          _Row('Oylik daromad', AppFormatters.currency(profile.monthlyIncome)),
                          _Row('Oylik xarajat', AppFormatters.currency(profile.monthlyExpenses)),
                          _Row('Mavjud qarz', AppFormatters.currency(profile.existingDebt)),
                          _Row('Jamg\'arma', AppFormatters.currency(profile.savings)),
                          _Row('Mulk qiymati', AppFormatters.currency(profile.assetsValue)),
                          _Row('Qarz/daromad', profile.debtToIncomeRatio.toStringAsFixed(2)),
                          _Row('Ko\'chmas mulk', profile.hasProperty ? 'Ha' : 'Yo\'q'),
                          _Row('Avtomobil', profile.hasCar ? 'Ha' : 'Yo\'q'),
                        ],
                      )
                    : const SizedBox.shrink(),
                loading: () => const SizedBox.shrink(),
                error: (err, st) => const SizedBox.shrink(),
              ),
              const SizedBox(height: 12),

              // Kredit tarixi
              historyAsync.when(
                data: (history) => history != null
                    ? _InfoCard(
                        title: 'Kredit tarixi',
                        rows: [
                          _Row('Oldingi kreditlar', history.previousLoansCount.toString()),
                          _Row('To\'lovsizliklar', history.defaultsCount.toString()),
                          _Row('Kechiktirilgan to\'lovlar', history.latePaymentsCount.toString()),
                          _Row('Maks. kechikish', '${history.maxDelayDays} kun'),
                          _Row('Kredit reytingi', history.currentCreditScore.toString()),
                          _Row('Jami kredit', AppFormatters.currency(history.totalCreditUsed)),
                          _Row('Eng eski hisob', '${history.oldestAccountYears.toStringAsFixed(1)} yil'),
                        ],
                      )
                    : const SizedBox.shrink(),
                loading: () => const SizedBox.shrink(),
                error: (err, st) => const SizedBox.shrink(),
              ),
              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: () => context.push('/assessment/new?clientId=$clientId'),
                icon: const Icon(Icons.assessment_outlined),
                label: const Text('Kredit baholash'),
              ),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Xatolik: $e')),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.deleteConfirmTitle),
        content: Text(ctx.l10n.deleteConfirmMsg),
        actions: [
          TextButton(
            onPressed: () => ctx.pop(false),
            child: Text(ctx.l10n.cancel),
          ),
          TextButton(
            onPressed: () => ctx.pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: Text(ctx.l10n.delete),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      await ref.read(clientRepositoryProvider).delete(clientId);
      if (context.mounted) context.pop();
    }
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final List<_Row> rows;

  const _InfoCard({required this.title, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.primary)),
            const SizedBox(height: 12),
            ...rows.map((r) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(r.label, style: Theme.of(context).textTheme.bodySmall),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(r.value, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}

class _Row {
  final String label;
  final String value;

  const _Row(this.label, this.value);
}
