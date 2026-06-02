import 'package:drift/drift.dart';

import '../../domain/entities/client.dart';
import '../../domain/entities/credit_history.dart';
import '../../domain/entities/financial_profile.dart';
import '../datasources/local/app_database.dart';

Client clientFromDb(ClientsTableData row) => Client(
  id: row.id,
  fullName: row.fullName,
  birthDate: row.birthDate,
  gender: row.gender,
  maritalStatus: row.maritalStatus,
  dependentsCount: row.dependentsCount,
  educationLevel: row.educationLevel,
  employmentStatus: row.employmentStatus,
  employmentYears: row.employmentYears,
  region: row.region,
  phone: row.phone,
  createdAt: row.createdAt,
);

ClientsTableCompanion clientToCompanion(Client c) => ClientsTableCompanion(
  id: c.id != null ? Value(c.id!) : const Value.absent(),
  fullName: Value(c.fullName),
  birthDate: Value(c.birthDate),
  gender: Value(c.gender),
  maritalStatus: Value(c.maritalStatus),
  dependentsCount: Value(c.dependentsCount),
  educationLevel: Value(c.educationLevel),
  employmentStatus: Value(c.employmentStatus),
  employmentYears: Value(c.employmentYears),
  region: Value(c.region),
  phone: Value(c.phone),
  createdAt: Value(c.createdAt),
);

FinancialProfile financialProfileFromDb(FinancialProfilesTableData row) =>
    FinancialProfile(
      id: row.id,
      clientId: row.clientId,
      monthlyIncome: row.monthlyIncome,
      monthlyExpenses: row.monthlyExpenses,
      existingDebt: row.existingDebt,
      savings: row.savings,
      assetsValue: row.assetsValue,
      hasProperty: row.hasProperty,
      hasCar: row.hasCar,
      updatedAt: row.updatedAt,
    );

FinancialProfilesTableCompanion financialProfileToCompanion(
  FinancialProfile p,
) => FinancialProfilesTableCompanion(
  id: p.id != null ? Value(p.id!) : const Value.absent(),
  clientId: Value(p.clientId),
  monthlyIncome: Value(p.monthlyIncome),
  monthlyExpenses: Value(p.monthlyExpenses),
  existingDebt: Value(p.existingDebt),
  savings: Value(p.savings),
  assetsValue: Value(p.assetsValue),
  hasProperty: Value(p.hasProperty),
  hasCar: Value(p.hasCar),
  debtToIncomeRatio: Value(p.debtToIncomeRatio),
  updatedAt: Value(p.updatedAt),
);

CreditHistory creditHistoryFromDb(CreditHistoriesTableData row) =>
    CreditHistory(
      id: row.id,
      clientId: row.clientId,
      previousLoansCount: row.previousLoansCount,
      defaultsCount: row.defaultsCount,
      latePaymentsCount: row.latePaymentsCount,
      maxDelayDays: row.maxDelayDays,
      currentCreditScore: row.currentCreditScore,
      totalCreditUsed: row.totalCreditUsed,
      oldestAccountYears: row.oldestAccountYears,
    );

CreditHistoriesTableCompanion creditHistoryToCompanion(CreditHistory h) =>
    CreditHistoriesTableCompanion(
      id: h.id != null ? Value(h.id!) : const Value.absent(),
      clientId: Value(h.clientId),
      previousLoansCount: Value(h.previousLoansCount),
      defaultsCount: Value(h.defaultsCount),
      latePaymentsCount: Value(h.latePaymentsCount),
      maxDelayDays: Value(h.maxDelayDays),
      currentCreditScore: Value(h.currentCreditScore),
      totalCreditUsed: Value(h.totalCreditUsed),
      oldestAccountYears: Value(h.oldestAccountYears),
    );
