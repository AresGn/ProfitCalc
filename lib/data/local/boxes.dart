/// Définit les noms des boxes Hive utilisées dans l'application
class HiveBoxes {
  HiveBoxes._();

  /// Box pour les paramètres de l'application
  static const String settings = 'settings';

  /// Box pour les commandes
  static const String orders = 'orders';

  /// Box pour les équipements
  static const String equipment = 'equipment';

  /// Box pour les templates d'ingrédients
  static const String templates = 'templates';

  /// Box pour les ingrédients
  static const String ingredients = 'ingredients';

  /// Box pour les coûts additionnels
  static const String additionalCosts = 'additional_costs';

  /// Clé pour les paramètres dans la box settings
  static const String settingsKey = 'app_settings';

  /// Liste de toutes les boxes utilisées
  static const List<String> allBoxes = [
    settings,
    orders,
    equipment,
    templates,
    ingredients,
    additionalCosts,
  ];
}
