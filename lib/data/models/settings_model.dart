import 'package:hive/hive.dart';

part 'settings_model.g.dart';

/// Modèle pour les paramètres de l'application
@HiveType(typeId: 0)
class SettingsModel extends HiveObject {
  /// Indique si c'est le premier lancement de l'application
  @HiveField(0)
  bool isFirstLaunch;

  /// Devise utilisée dans l'application
  @HiveField(1)
  String currency;

  /// Langue de l'application
  @HiveField(2)
  String language;

  /// Indique si l'onboarding a été complété
  @HiveField(3)
  bool completedOnboarding;

  /// Coût horaire par défaut du travail
  @HiveField(4)
  double? defaultLaborCost;

  /// Marge bénéficiaire par défaut (en pourcentage)
  @HiveField(5)
  double? defaultProfitMargin;

  /// Thème de l'application (light, dark, system)
  @HiveField(6)
  String theme;

  /// Nom de l'entreprise
  @HiveField(7)
  String? companyName;

  /// Informations de contact
  @HiveField(8)
  String? contactInfo;

  /// Constructeur
  SettingsModel({
    this.isFirstLaunch = true,
    this.currency = 'FCFA',
    this.language = 'fr',
    this.completedOnboarding = false,
    this.defaultLaborCost,
    this.defaultProfitMargin,
    this.theme = 'system',
    this.companyName,
    this.contactInfo,
  });

  /// Constructeur par défaut avec les valeurs initiales
  factory SettingsModel.defaultSettings() {
    return SettingsModel(
      isFirstLaunch: true,
      currency: 'FCFA',
      language: 'fr',
      completedOnboarding: false,
      defaultLaborCost: 0.0,
      defaultProfitMargin: 30.0, // 30% par défaut
      theme: 'system',
    );
  }

  /// Copie le modèle avec de nouvelles valeurs
  SettingsModel copyWith({
    bool? isFirstLaunch,
    String? currency,
    String? language,
    bool? completedOnboarding,
    double? defaultLaborCost,
    double? defaultProfitMargin,
    String? theme,
    String? companyName,
    String? contactInfo,
  }) {
    return SettingsModel(
      isFirstLaunch: isFirstLaunch ?? this.isFirstLaunch,
      currency: currency ?? this.currency,
      language: language ?? this.language,
      completedOnboarding: completedOnboarding ?? this.completedOnboarding,
      defaultLaborCost: defaultLaborCost ?? this.defaultLaborCost,
      defaultProfitMargin: defaultProfitMargin ?? this.defaultProfitMargin,
      theme: theme ?? this.theme,
      companyName: companyName ?? this.companyName,
      contactInfo: contactInfo ?? this.contactInfo,
    );
  }

  /// Convertit le modèle en Map
  Map<String, dynamic> toMap() {
    return {
      'isFirstLaunch': isFirstLaunch,
      'currency': currency,
      'language': language,
      'completedOnboarding': completedOnboarding,
      'defaultLaborCost': defaultLaborCost,
      'defaultProfitMargin': defaultProfitMargin,
      'theme': theme,
      'companyName': companyName,
      'contactInfo': contactInfo,
    };
  }

  /// Crée un modèle à partir d'une Map
  factory SettingsModel.fromMap(Map<String, dynamic> map) {
    return SettingsModel(
      isFirstLaunch: map['isFirstLaunch'] ?? true,
      currency: map['currency'] ?? 'FCFA',
      language: map['language'] ?? 'fr',
      completedOnboarding: map['completedOnboarding'] ?? false,
      defaultLaborCost: map['defaultLaborCost']?.toDouble(),
      defaultProfitMargin: map['defaultProfitMargin']?.toDouble(),
      theme: map['theme'] ?? 'system',
      companyName: map['companyName'],
      contactInfo: map['contactInfo'],
    );
  }

  @override
  String toString() {
    return 'SettingsModel('
        'isFirstLaunch: $isFirstLaunch, '
        'currency: $currency, '
        'language: $language, '
        'completedOnboarding: $completedOnboarding, '
        'defaultLaborCost: $defaultLaborCost, '
        'defaultProfitMargin: $defaultProfitMargin, '
        'theme: $theme, '
        'companyName: $companyName, '
        'contactInfo: $contactInfo'
        ')';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SettingsModel &&
        other.isFirstLaunch == isFirstLaunch &&
        other.currency == currency &&
        other.language == language &&
        other.completedOnboarding == completedOnboarding &&
        other.defaultLaborCost == defaultLaborCost &&
        other.defaultProfitMargin == defaultProfitMargin &&
        other.theme == theme &&
        other.companyName == companyName &&
        other.contactInfo == contactInfo;
  }

  @override
  int get hashCode {
    return isFirstLaunch.hashCode ^
        currency.hashCode ^
        language.hashCode ^
        completedOnboarding.hashCode ^
        defaultLaborCost.hashCode ^
        defaultProfitMargin.hashCode ^
        theme.hashCode ^
        companyName.hashCode ^
        contactInfo.hashCode;
  }
}
