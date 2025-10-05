/// Définit toutes les routes de navigation de l'application
class AppRoutes {
  AppRoutes._();

  // Routes principales
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String dashboard = '/dashboard';

  // Routes des commandes
  static const String orders = '/orders';
  static const String orderDetails = '/orders/details';
  static const String newOrder = '/orders/new';
  static const String editOrder = '/orders/edit';

  // Routes des équipements
  static const String equipment = '/equipment';
  static const String equipmentDetails = '/equipment/details';
  static const String addEquipment = '/equipment/add';
  static const String editEquipment = '/equipment/edit';

  // Routes des templates
  static const String templates = '/templates';
  static const String templateDetails = '/templates/details';
  static const String addTemplate = '/templates/add';
  static const String editTemplate = '/templates/edit';

  // Routes des statistiques
  static const String statistics = '/statistics';

  // Routes des paramètres
  static const String settings = '/settings';
  static const String profile = '/settings/profile';
  static const String preferences = '/settings/preferences';
  static const String about = '/settings/about';

  // Noms des routes pour la navigation
  static const String splashName = 'splash';
  static const String onboardingName = 'onboarding';
  static const String dashboardName = 'dashboard';
  static const String ordersName = 'orders';
  static const String orderDetailsName = 'orderDetails';
  static const String newOrderName = 'newOrder';
  static const String editOrderName = 'editOrder';
  static const String equipmentName = 'equipment';
  static const String equipmentDetailsName = 'equipmentDetails';
  static const String addEquipmentName = 'addEquipment';
  static const String editEquipmentName = 'editEquipment';
  static const String templatesName = 'templates';
  static const String templateDetailsName = 'templateDetails';
  static const String addTemplateName = 'addTemplate';
  static const String editTemplateName = 'editTemplate';
  static const String statisticsName = 'statistics';
  static const String settingsName = 'settings';
  static const String profileName = 'profile';
  static const String preferencesName = 'preferences';
  static const String aboutName = 'about';

  // Paramètres de route
  static const String orderIdParam = 'orderId';
  static const String equipmentIdParam = 'equipmentId';
  static const String templateIdParam = 'templateId';

  // Routes avec paramètres
  static String orderDetailsWithId(String orderId) => '/orders/details/$orderId';
  static String editOrderWithId(String orderId) => '/orders/edit/$orderId';
  static String equipmentDetailsWithId(String equipmentId) => '/equipment/details/$equipmentId';
  static String editEquipmentWithId(String equipmentId) => '/equipment/edit/$equipmentId';
  static String templateDetailsWithId(String templateId) => '/templates/details/$templateId';
  static String editTemplateWithId(String templateId) => '/templates/edit/$templateId';
}
