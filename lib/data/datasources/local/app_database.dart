import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'daos/assessments_dao.dart';
import 'daos/clients_dao.dart';
import 'daos/credit_histories_dao.dart';
import 'daos/financial_profiles_dao.dart';
import 'daos/loan_applications_dao.dart';
import 'daos/model_metadata_dao.dart';
import 'tables/assessment_factors_table.dart';
import 'tables/assessments_table.dart';
import 'tables/clients_table.dart';
import 'tables/credit_histories_table.dart';
import 'tables/financial_profiles_table.dart';
import 'tables/loan_applications_table.dart';
import 'tables/model_metadata_table.dart';
import 'tables/recommendations_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    ClientsTable,
    FinancialProfilesTable,
    CreditHistoriesTable,
    LoanApplicationsTable,
    AssessmentsTable,
    AssessmentFactorsTable,
    RecommendationsTable,
    ModelMetadataTable,
  ],
  daos: [
    ClientsDao,
    FinancialProfilesDao,
    CreditHistoriesDao,
    LoanApplicationsDao,
    AssessmentsDao,
    ModelMetadataDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {},
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'kredit_baholash',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationDocumentsDirectory,
      ),
    );
  }
}
