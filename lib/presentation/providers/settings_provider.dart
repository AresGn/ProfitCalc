import 'package:flutter/foundation.dart';
import '../../data/models/settings_model.dart';
import '../../data/repositories/settings_repository.dart';

/// Provider pour gérer l'état des paramètres de l'application
class SettingsProvider extends ChangeNotifier {
  final SettingsRepository _repository = SettingsRepository.instance;
  
  SettingsModel _settings = SettingsModel.defaultSettings();
  bool _isLoading = false;
  String? _error;

  /// Paramètres actuels
  SettingsModel get settings => _settings;

  /// Indique si une opération est en cours
  bool get isLoading => _isLoading;

  /// Message d'erreur s'il y en a un
  String? get error => _error;

  // Getters pour accès rapide aux propriétés importantes
  bool get isFirstLaunch => _settings.isFirstLaunch;
  bool get completedOnboarding => _settings.completedOnboarding;
  String get currency => _settings.currency;
  String get language => _settings.language;
  String get theme => _settings.theme;
  double? get defaultLaborCost => _settings.defaultLaborCost;
  double? get defaultProfitMargin => _settings.defaultProfitMargin;
  String? get companyName => _settings.companyName;
  String? get contactInfo => _settings.contactInfo;

  /// Initialise le provider en chargeant les paramètres
  Future<void> init() async {
    await loadSettings();
  }

  /// Charge les paramètres depuis le repository
  Future<void> loadSettings() async {
    try {
      _setLoading(true);
      _clearError();
      
      _settings = _repository.getSettings();
      
      print('✅ Paramètres chargés: ${_settings.toString()}');
    } catch (e) {
      _setError('Erreur lors du chargement des paramètres: $e');
      print('❌ Erreur lors du chargement des paramètres: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Sauvegarde les paramètres
  Future<void> saveSettings(SettingsModel newSettings) async {
    try {
      _setLoading(true);
      _clearError();
      
      await _repository.saveSettings(newSettings);
      _settings = newSettings;
      
      print('✅ Paramètres sauvegardés');
    } catch (e) {
      _setError('Erreur lors de la sauvegarde: $e');
      print('❌ Erreur lors de la sauvegarde des paramètres: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  /// Met à jour les paramètres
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
      _setLoading(true);
      _clearError();
      
      await _repository.updateSettings(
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
      
      // Recharge les paramètres pour s'assurer qu'ils sont à jour
      _settings = _repository.getSettings();
      
      print('✅ Paramètres mis à jour');
    } catch (e) {
      _setError('Erreur lors de la mise à jour: $e');
      print('❌ Erreur lors de la mise à jour des paramètres: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  /// Complète le premier lancement
  Future<void> completeFirstLaunch() async {
    await updateSettings(isFirstLaunch: false);
  }

  /// Complète l'onboarding
  Future<void> completeOnboarding() async {
    await updateSettings(
      completedOnboarding: true,
      isFirstLaunch: false,
    );
  }

  /// Met à jour la devise
  Future<void> updateCurrency(String newCurrency) async {
    await updateSettings(currency: newCurrency);
  }

  /// Met à jour la langue
  Future<void> updateLanguage(String newLanguage) async {
    await updateSettings(language: newLanguage);
  }

  /// Met à jour le thème
  Future<void> updateTheme(String newTheme) async {
    await updateSettings(theme: newTheme);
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

  /// Configure la devise et la langue (utilisé dans l'onboarding)
  Future<void> setupCurrencyAndLanguage({
    required String currency,
    required String language,
  }) async {
    await updateSettings(
      currency: currency,
      language: language,
    );
  }

  /// Réinitialise tous les paramètres
  Future<void> resetToDefaults() async {
    try {
      _setLoading(true);
      _clearError();
      
      await _repository.resetToDefaults();
      _settings = _repository.getSettings();
      
      print('✅ Paramètres réinitialisés');
    } catch (e) {
      _setError('Erreur lors de la réinitialisation: $e');
      print('❌ Erreur lors de la réinitialisation: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  /// Vérifie si l'application doit afficher l'onboarding
  bool shouldShowOnboarding() {
    return isFirstLaunch || !completedOnboarding;
  }

  /// Obtient la route initiale basée sur l'état des paramètres
  String getInitialRoute() {
    if (shouldShowOnboarding()) {
      return '/onboarding';
    } else {
      return '/dashboard';
    }
  }

  /// Méthodes privées pour gérer l'état

  void _setLoading(bool loading) {
    if (_isLoading != loading) {
      _isLoading = loading;
      notifyListeners();
    }
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    if (_error != null) {
      _error = null;
      notifyListeners();
    }
  }

  /// Méthodes utilitaires

  /// Obtient le symbole de la devise actuelle
  String getCurrencySymbol() {
    switch (currency) {
      case 'FCFA':
      case 'XOF':
      case 'XAF':
        return 'FCFA';
      case 'GNF':
        return 'GNF';
      case 'EUR':
        return '€';
      case 'USD':
        return '\$';
      default:
        return currency;
    }
  }

  /// Formate un montant avec la devise actuelle
  String formatCurrency(double amount) {
    final symbol = getCurrencySymbol();
    return '${amount.toStringAsFixed(0)} $symbol';
  }

  /// Obtient les devises disponibles
  List<Map<String, String>> getAvailableCurrencies() {
    return [
      {'code': 'FCFA', 'name': 'Franc CFA'},
      {'code': 'XOF', 'name': 'Franc CFA (XOF)'},
      {'code': 'XAF', 'name': 'Franc CFA (XAF)'},
      {'code': 'GNF', 'name': 'Franc Guinéen'},
      {'code': 'EUR', 'name': 'Euro'},
      {'code': 'USD', 'name': 'Dollar US'},
    ];
  }

  /// Obtient les langues disponibles
  List<Map<String, String>> getAvailableLanguages() {
    return [
      {'code': 'fr', 'name': 'Français'},
      {'code': 'en', 'name': 'English'},
    ];
  }

  /// Obtient les thèmes disponibles
  List<Map<String, String>> getAvailableThemes() {
    return [
      {'code': 'light', 'name': 'Clair'},
      {'code': 'dark', 'name': 'Sombre'},
      {'code': 'system', 'name': 'Système'},
    ];
  }
}
