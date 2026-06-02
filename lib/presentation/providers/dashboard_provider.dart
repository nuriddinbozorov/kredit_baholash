import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/assessment.dart';
import 'database_provider.dart';

class DashboardStats {
  final int totalClients;
  final int totalAssessments;
  final int lowRisk;
  final int mediumRisk;
  final int highRisk;
  final List<Assessment> recentAssessments;

  const DashboardStats({
    required this.totalClients,
    required this.totalAssessments,
    required this.lowRisk,
    required this.mediumRisk,
    required this.highRisk,
    required this.recentAssessments,
  });

  double get approvalRate =>
      totalAssessments > 0 ? lowRisk / totalAssessments : 0;
}

final dashboardStatsProvider = StreamProvider<DashboardStats>((ref) async* {
  final clientRepo = ref.watch(clientRepositoryProvider);
  final assessmentRepo = ref.watch(assessmentRepositoryProvider);

  yield* assessmentRepo.watchRecentAssessments(100).asyncMap((recent) async {
    final totalClients = await clientRepo.count();
    final low = await assessmentRepo.countByCategory('low');
    final medium = await assessmentRepo.countByCategory('medium');
    final high = await assessmentRepo.countByCategory('high');
    final total = low + medium + high;

    return DashboardStats(
      totalClients: totalClients,
      totalAssessments: total,
      lowRisk: low,
      mediumRisk: medium,
      highRisk: high,
      recentAssessments: recent.take(5).toList(),
    );
  });
});
