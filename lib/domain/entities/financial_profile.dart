import 'package:equatable/equatable.dart';

class FinancialProfile extends Equatable {
  final int? id;
  final int clientId;
  final double monthlyIncome;
  final double monthlyExpenses;
  final double existingDebt;
  final double savings;
  final double assetsValue;
  final bool hasProperty;
  final bool hasCar;
  final double debtToIncomeRatio;
  final DateTime updatedAt;

  const FinancialProfile({
    this.id,
    required this.clientId,
    required this.monthlyIncome,
    required this.monthlyExpenses,
    required this.existingDebt,
    required this.savings,
    required this.assetsValue,
    required this.hasProperty,
    required this.hasCar,
    required this.updatedAt,
  }) : debtToIncomeRatio = monthlyIncome > 0
           ? existingDebt / monthlyIncome
           : 0;

  FinancialProfile copyWith({
    int? id,
    int? clientId,
    double? monthlyIncome,
    double? monthlyExpenses,
    double? existingDebt,
    double? savings,
    double? assetsValue,
    bool? hasProperty,
    bool? hasCar,
    DateTime? updatedAt,
  }) {
    return FinancialProfile(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      monthlyIncome: monthlyIncome ?? this.monthlyIncome,
      monthlyExpenses: monthlyExpenses ?? this.monthlyExpenses,
      existingDebt: existingDebt ?? this.existingDebt,
      savings: savings ?? this.savings,
      assetsValue: assetsValue ?? this.assetsValue,
      hasProperty: hasProperty ?? this.hasProperty,
      hasCar: hasCar ?? this.hasCar,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    clientId,
    monthlyIncome,
    monthlyExpenses,
    existingDebt,
    savings,
    assetsValue,
    hasProperty,
    hasCar,
  ];
}
