import 'package:hive/hive.dart';
import '../models/settings_model.dart';
import '../local/hive_service.dart';
import '../local/boxes.dart';

/// Repository pour gérer les paramètres de l'application
class SettingsRepository {
  static SettingsRepository? _instance;
  static SettingsRepository get instance => _instance ??= SettingsRepository._();
  
  SettingsRepository._();

  /// Obtient la box des paramètres
  Box<SettingsModel> get _settingsBox => HiveService.instance.settingsBox;

  /// Obtient les paramètres actuels ou crée des paramètres par défaut
  SettingsModel getSettings() {
    try {
      final settings = _settingsBox.get(HiveBoxes.settingsKey);
      if (settings != null) {
        return settings;
      } else {
        // Crée et sauvegarde les paramètres par défaut
        final defaultSettings = SettingsModel.defaultSettings();
        _settingsBox.put(HiveBoxes.settingsKey, defaultSettings);
        return defaultSettings;
      }
    } catch (e) {
      print('❌ Erreur lors de la récupération des paramètres: $e');
      // Retourne les paramètres par défaut en cas d'erreur
      return SettingsModel.defaultSettings();
    }
  }

  /// Sauvegarde les paramètres
  Future<void> saveSettings(SettingsModel settings) async {
    try {
      await _settingsBox.put(HiveBoxes.settingsKey, settings);
      print('✅ Paramètres sauvegardés');
    } catch (e) {
      print('❌ Erreur lors de la sauvegarde des paramètres: $e');
      rethrow;
    }
  }

  /// Met à jour les paramètres avec de nouvelles valeurs
  Future<void> updateSettings({
    bool? isFirstLaunch,
    String? currency,
    String? language,
    bool? completedOnboarding,
    double? defaultLaborCost,
    double? defaultProfitMargin,
    String? theme,
    String? companyName,
    String? contactInfo,
  }) async {
    try {
      final currentSettings = getSettings();
      final updatedSettings = currentSettings.copyWith(
        isFirstLaunch: isFirstLaunch,
        currency: currency,
        language: language,
        completedOnboarding: completedOnboarding,
        defaultLaborCost: defaultLaborCost,
        defaultProfitMargin: defaultProfitMargin,
        theme: theme,
        companyName: companyName,
        contactInfo: contactInfo,
      );
      
      await saveSettings(updatedSettings);
    } catch (e) {
      print('❌ Erreur lors de la mise à jour des paramètres: $e');
      rethrow;
    }
  }

  /// Marque le premier lancement comme terminé
  Future<void> completeFirstLaunch() async {
    await updateSettings(isFirstLaunch: false);
  }

  /// Marque l'onboarding comme terminé
  Future<void> completeOnboarding() async {
    await updateSettings(
      completedOnboarding: true,
      isFirstLaunch: false,
    );
  }

  /// Met à jour la devise
  Future<void> updateCurrency(String currency) async {
    await updateSettings(currency: currency);
  }

  /// Met à jour la langue
  Future<void> updateLanguage(String language) async {
    await updateSettings(language: language);
  }

  /// Met à jour le thème
  Future<void> updateTheme(String theme) async {
    await updateSettings(theme: theme);
  }

  /// Met à jour les informations de l'entreprise
  Future<void> updateCompanyInfo({
    String? companyName,
    String? contactInfo,
  }) async {
    await updateSettings(
      companyName: companyName,
      contactInfo: contactInfo,
    );
  }

  /// Met à jour les paramètres de calcul par défaut
  Future<void> updateDefaultCalculationSettings({
    double? defaultLaborCost,
    double? defaultProfitMargin,
  }) async {
    await updateSettings(
      defaultLaborCost: defaultLaborCost,
      defaultProfitMargin: defaultProfitMargin,
    );
  }

  /// Vérifie si c'est le premier lancement
  bool isFirstLaunch() {
    return getSettings().isFirstLaunch;
  }

  /// Vérifie si l'onboarding a été complété
  bool isOnboardingCompleted() {
    return getSettings().completedOnboarding;
  }

  /// Obtient la devise actuelle
  String getCurrentCurrency() {
    return getSettings().currency;
  }

  /// Obtient la langue actuelle
  String getCurrentLanguage() {
    return getSettings().language;
  }

  /// Obtient le thème actuel
  String getCurrentTheme() {
    return getSettings().theme;
  }

  /// Obtient le coût horaire par défaut
  double? getDefaultLaborCost() {
    return getSettings().defaultLaborCost;
  }

  /// Obtient la marge bénéficiaire par défaut
  double? getDefaultProfitMargin() {
    return getSettings().defaultProfitMargin;
  }

  /// Obtient les informations de l'entreprise
  Map<String, String?> getCompanyInfo() {
    final settings = getSettings();
    return {
      'companyName': settings.companyName,
      'contactInfo': settings.contactInfo,
    };
  }

  /// Réinitialise tous les paramètres aux valeurs par défaut
  Future<void> resetToDefaults() async {
    try {
      final defaultSettings = SettingsModel.defaultSettings();
      await saveSettings(defaultSettings);
      print('✅ Paramètres réinitialisés aux valeurs par défaut');
    } catch (e) {
      print('❌ Erreur lors de la réinitialisation des paramètres: $e');
      rethrow;
    }
  }

  /// Supprime tous les paramètres
  Future<void> clearSettings() async {
    try {
      await _settingsBox.delete(HiveBoxes.settingsKey);
      print('✅ Paramètres supprimés');
    } catch (e) {
      print('❌ Erreur lors de la suppression des paramètres: $e');
      rethrow;
    }
  }

  /// Écoute les changements des paramètres
  Stream<SettingsModel> watchSettings() {
    return _settingsBox.watch(key: HiveBoxes.settingsKey).map((event) {
      if (event.value != null) {
        return event.value as SettingsModel;
      } else {
        return SettingsModel.defaultSettings();
      }
    });
  }

  /// Obtient des informations de débogage sur les paramètres
  Map<String, dynamic> getDebugInfo() {
    final settings = getSettings();
    return {
      'boxLength': _settingsBox.length,
      'boxKeys': _settingsBox.keys.toList(),
      'currentSettings': settings.toMap(),
      'isFirstLaunch': settings.isFirstLaunch,
      'completedOnboarding': settings.completedOnboarding,
    };
  }
}
