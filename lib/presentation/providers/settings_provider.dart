import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';

class AppSettings {
  final double lowRiskThreshold;
  final double highRiskThreshold;
  final String defaultModel;
  final String locale;

  const AppSettings({
    this.lowRiskThreshold = AppConstants.defaultLowRiskThreshold,
    this.highRiskThreshold = AppConstants.defaultHighRiskThreshold,
    this.defaultModel = AppConstants.modelEnsemble,
    this.locale = 'uz',
  });

  AppSettings copyWith({
    double? lowRiskThreshold,
    double? highRiskThreshold,
    String? defaultModel,
    String? locale,
  }) {
    return AppSettings(
      lowRiskThreshold: lowRiskThreshold ?? this.lowRiskThreshold,
      highRiskThreshold: highRiskThreshold ?? this.highRiskThreshold,
      defaultModel: defaultModel ?? this.defaultModel,
      locale: locale ?? this.locale,
    );
  }
}

class SettingsNotifier extends AsyncNotifier<AppSettings> {
  @override
  Future<AppSettings> build() async {
    final prefs = await SharedPreferences.getInstance();
    return AppSettings(
      lowRiskThreshold:
          prefs.getDouble(AppConstants.keyLowThreshold) ??
          AppConstants.defaultLowRiskThreshold,
      highRiskThreshold:
          prefs.getDouble(AppConstants.keyHighThreshold) ??
          AppConstants.defaultHighRiskThreshold,
      defaultModel:
          prefs.getString(AppConstants.keyDefaultModel) ??
          AppConstants.modelEnsemble,
      locale: prefs.getString(AppConstants.keyLocale) ?? 'uz',
    );
  }

  Future<void> updateThresholds(double low, double high) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(AppConstants.keyLowThreshold, low);
    await prefs.setDouble(AppConstants.keyHighThreshold, high);
    state = AsyncData(
      state.value!.copyWith(lowRiskThreshold: low, highRiskThreshold: high),
    );
  }

  Future<void> updateDefaultModel(String model) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.keyDefaultModel, model);
    state = AsyncData(state.value!.copyWith(defaultModel: model));
  }

  Future<void> updateLocale(String locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.keyLocale, locale);
    state = AsyncData(state.value!.copyWith(locale: locale));
  }
}

final settingsProvider = AsyncNotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);
