import 'package:equatable/equatable.dart';

class CreditHistory extends Equatable {
  final int? id;
  final int clientId;
  final int previousLoansCount;
  final int defaultsCount;
  final int latePaymentsCount;
  final int maxDelayDays;
  final int currentCreditScore;
  final double totalCreditUsed;
  final double oldestAccountYears;

  const CreditHistory({
    this.id,
    required this.clientId,
    required this.previousLoansCount,
    required this.defaultsCount,
    required this.latePaymentsCount,
    required this.maxDelayDays,
    required this.currentCreditScore,
    required this.totalCreditUsed,
    required this.oldestAccountYears,
  });

  CreditHistory copyWith({
    int? id,
    int? clientId,
    int? previousLoansCount,
    int? defaultsCount,
    int? latePaymentsCount,
    int? maxDelayDays,
    int? currentCreditScore,
    double? totalCreditUsed,
    double? oldestAccountYears,
  }) {
    return CreditHistory(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      previousLoansCount: previousLoansCount ?? this.previousLoansCount,
      defaultsCount: defaultsCount ?? this.defaultsCount,
      latePaymentsCount: latePaymentsCount ?? this.latePaymentsCount,
      maxDelayDays: maxDelayDays ?? this.maxDelayDays,
      currentCreditScore: currentCreditScore ?? this.currentCreditScore,
      totalCreditUsed: totalCreditUsed ?? this.totalCreditUsed,
      oldestAccountYears: oldestAccountYears ?? this.oldestAccountYears,
    );
  }

  @override
  List<Object?> get props => [
    id,
    clientId,
    previousLoansCount,
    defaultsCount,
    latePaymentsCount,
    maxDelayDays,
    currentCreditScore,
    totalCreditUsed,
    oldestAccountYears,
  ];
}
