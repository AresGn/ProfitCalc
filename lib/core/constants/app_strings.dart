/// Définit toutes les chaînes de caractères utilisées dans l'application
class AppStrings {
  AppStrings._();

  // Nom de l'application
  static const String appName = 'ProfitCalc';
  static const String appDescription = 'Calculez votre rentabilité en toute simplicité';

  // Splash Screen
  static const String loading = 'Chargement...';
  static const String initializing = 'Initialisation...';

  // Onboarding
  static const String welcome = 'Bienvenue';
  static const String welcomeTitle = 'Bienvenue sur ProfitCalc';
  static const String welcomeDescription = 'Calculez votre rentabilité et gérez vos commandes en toute simplicité';

  static const String calculateCostsTitle = 'Connaissez vos vrais coûts';
  static const String calculateCostsDescription = 'Incluez les ingrédients, l\'électricité, le temps de travail et l\'amortissement de vos équipements';

  static const String analyzeProfitTitle = 'Maximisez vos profits';
  static const String analyzeProfitDescription = 'Visualisez vos marges et suivez la rentabilité de chaque commande';

  static const String quickSetupTitle = 'Configuration rapide';
  static const String quickSetupDescription = 'Configurez votre devise et votre langue préférées';

  // Navigation
  static const String next = 'Suivant';
  static const String skip = 'Passer';
  static const String start = 'Commencer';
  static const String back = 'Retour';
  static const String finish = 'Terminer';
  static const String cancel = 'Annuler';
  static const String save = 'Enregistrer';
  static const String delete = 'Supprimer';
  static const String edit = 'Modifier';
  static const String add = 'Ajouter';
  static const String remove = 'Retirer';
  static const String confirm = 'Confirmer';

  // Configuration
  static const String currency = 'Devise';
  static const String language = 'Langue';
  static const String selectCurrency = 'Sélectionnez votre devise';
  static const String selectLanguage = 'Sélectionnez votre langue';

  // Devises
  static const String fcfa = 'FCFA';
  static const String xof = 'XOF';
  static const String xaf = 'XAF';
  static const String gnf = 'GNF';
  static const String eur = 'EUR';
  static const String usd = 'USD';

  // Langues
  static const String french = 'Français';
  static const String english = 'English';

  // Dashboard
  static const String dashboard = 'Tableau de bord';
  static const String overview = 'Vue d\'ensemble';
  static const String recentOrders = 'Commandes récentes';
  static const String statistics = 'Statistiques';
  static const String quickActions = 'Actions rapides';

  // Commandes
  static const String orders = 'Commandes';
  static const String newOrder = 'Nouvelle commande';
  static const String orderDetails = 'Détails de la commande';
  static const String myOrders = 'Mes commandes';
  static const String orderHistory = 'Historique des commandes';

  // Équipements
  static const String equipment = 'Équipements';
  static const String myEquipment = 'Mes équipements';
  static const String addEquipment = 'Ajouter un équipement';
  static const String equipmentDetails = 'Détails de l\'équipement';

  // Calculs
  static const String totalCost = 'Coût total';
  static const String unitCost = 'Coût unitaire';
  static const String sellingPrice = 'Prix de vente';
  static const String profit = 'Bénéfice';
  static const String profitMargin = 'Marge bénéficiaire';
  static const String revenue = 'Chiffre d\'affaires';

  // États
  static const String pending = 'En attente';
  static const String inProgress = 'En cours';
  static const String completed = 'Terminé';
  static const String cancelled = 'Annulé';
  static const String delivered = 'Livré';

  // Messages d'erreur
  static const String error = 'Erreur';
  static const String errorGeneric = 'Une erreur s\'est produite';
  static const String errorNetwork = 'Erreur de connexion';
  static const String errorValidation = 'Veuillez vérifier les informations saisies';
  static const String errorRequired = 'Ce champ est obligatoire';
  static const String errorInvalidNumber = 'Veuillez saisir un nombre valide';
  static const String errorInvalidEmail = 'Veuillez saisir un email valide';

  // Messages de succès
  static const String success = 'Succès';
  static const String savedSuccessfully = 'Enregistré avec succès';
  static const String deletedSuccessfully = 'Supprimé avec succès';
  static const String updatedSuccessfully = 'Mis à jour avec succès';

  // Messages d'information
  static const String info = 'Information';
  static const String noData = 'Aucune donnée disponible';
  static const String noOrders = 'Aucune commande trouvée';
  static const String noEquipment = 'Aucun équipement trouvé';
  static const String emptyList = 'La liste est vide';

  // Confirmations
  static const String confirmDelete = 'Êtes-vous sûr de vouloir supprimer cet élément ?';
  static const String confirmCancel = 'Êtes-vous sûr de vouloir annuler ?';
  static const String unsavedChanges = 'Vous avez des modifications non enregistrées';

  // Paramètres
  static const String settings = 'Paramètres';
  static const String preferences = 'Préférences';
  static const String about = 'À propos';
  static const String version = 'Version';
  static const String theme = 'Thème';
  static const String lightTheme = 'Clair';
  static const String darkTheme = 'Sombre';
  static const String systemTheme = 'Système';

  // Formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
}
