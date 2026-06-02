import 'package:equatable/equatable.dart';

class LoanApplication extends Equatable {
  final int? id;
  final int clientId;
  final double amount;
  final int termMonths;
  final String purpose;
  final double interestRate;
  final DateTime applicationDate;
  final String status;

  const LoanApplication({
    this.id,
    required this.clientId,
    required this.amount,
    required this.termMonths,
    required this.purpose,
    required this.interestRate,
    required this.applicationDate,
    required this.status,
  });

  LoanApplication copyWith({
    int? id,
    int? clientId,
    double? amount,
    int? termMonths,
    String? purpose,
    double? interestRate,
    DateTime? applicationDate,
    String? status,
  }) {
    return LoanApplication(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      amount: amount ?? this.amount,
      termMonths: termMonths ?? this.termMonths,
      purpose: purpose ?? this.purpose,
      interestRate: interestRate ?? this.interestRate,
      applicationDate: applicationDate ?? this.applicationDate,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    id,
    clientId,
    amount,
    termMonths,
    purpose,
    interestRate,
    applicationDate,
    status,
  ];
}
