import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_routes.dart';
import '../presentation/providers/settings_provider.dart';
import '../presentation/screens/splash/splash_screen.dart';
import '../presentation/screens/onboarding/onboarding_screen.dart';

/// Configuration du routeur de l'application
class AppRouter {
  static AppRouter? _instance;
  static AppRouter get instance => _instance ??= AppRouter._();

  AppRouter._();

  GoRouter? _router;
  GoRouter get router {
    if (_router == null) {
      init();
    }
    return _router!;
  }

  /// Initialise le routeur
  void init() {
    _router = GoRouter(
      initialLocation: AppRoutes.splash,
      debugLogDiagnostics: true,
      routes: [
        // Route du splash screen
        GoRoute(
          path: AppRoutes.splash,
          name: AppRoutes.splashName,
          builder: (context, state) => const SplashScreen(),
        ),

        // Route de l'onboarding
        GoRoute(
          path: AppRoutes.onboarding,
          name: AppRoutes.onboardingName,
          builder: (context, state) => const OnboardingScreen(),
        ),

        // Route du dashboard (placeholder pour l'instant)
        GoRoute(
          path: AppRoutes.dashboard,
          name: AppRoutes.dashboardName,
          builder: (context, state) => const DashboardScreen(),
        ),

        // Routes futures pour les autres écrans
        // Ces routes seront implémentées dans les phases suivantes

        // Routes des commandes
        GoRoute(
          path: AppRoutes.orders,
          name: AppRoutes.ordersName,
          builder: (context, state) =>
              const PlaceholderScreen(title: 'Commandes'),
          routes: [
            GoRoute(
              path: 'details/:${AppRoutes.orderIdParam}',
              name: AppRoutes.orderDetailsName,
              builder: (context, state) {
                final orderId = state.pathParameters[AppRoutes.orderIdParam]!;
                return PlaceholderScreen(title: 'Détails commande $orderId');
              },
            ),
            GoRoute(
              path: 'new',
              name: AppRoutes.newOrderName,
              builder: (context, state) =>
                  const PlaceholderScreen(title: 'Nouvelle commande'),
            ),
            GoRoute(
              path: 'edit/:${AppRoutes.orderIdParam}',
              name: AppRoutes.editOrderName,
              builder: (context, state) {
                final orderId = state.pathParameters[AppRoutes.orderIdParam]!;
                return PlaceholderScreen(title: 'Modifier commande $orderId');
              },
            ),
          ],
        ),

        // Routes des équipements
        GoRoute(
          path: AppRoutes.equipment,
          name: AppRoutes.equipmentName,
          builder: (context, state) =>
              const PlaceholderScreen(title: 'Équipements'),
          routes: [
            GoRoute(
              path: 'details/:${AppRoutes.equipmentIdParam}',
              name: AppRoutes.equipmentDetailsName,
              builder: (context, state) {
                final equipmentId =
                    state.pathParameters[AppRoutes.equipmentIdParam]!;
                return PlaceholderScreen(
                    title: 'Détails équipement $equipmentId');
              },
            ),
            GoRoute(
              path: 'add',
              name: AppRoutes.addEquipmentName,
              builder: (context, state) =>
                  const PlaceholderScreen(title: 'Ajouter équipement'),
            ),
            GoRoute(
              path: 'edit/:${AppRoutes.equipmentIdParam}',
              name: AppRoutes.editEquipmentName,
              builder: (context, state) {
                final equipmentId =
                    state.pathParameters[AppRoutes.equipmentIdParam]!;
                return PlaceholderScreen(
                    title: 'Modifier équipement $equipmentId');
              },
            ),
          ],
        ),

        // Routes des templates
        GoRoute(
          path: AppRoutes.templates,
          name: AppRoutes.templatesName,
          builder: (context, state) =>
              const PlaceholderScreen(title: 'Templates'),
          routes: [
            GoRoute(
              path: 'details/:${AppRoutes.templateIdParam}',
              name: AppRoutes.templateDetailsName,
              builder: (context, state) {
                final templateId =
                    state.pathParameters[AppRoutes.templateIdParam]!;
                return PlaceholderScreen(title: 'Détails template $templateId');
              },
            ),
            GoRoute(
              path: 'add',
              name: AppRoutes.addTemplateName,
              builder: (context, state) =>
                  const PlaceholderScreen(title: 'Ajouter template'),
            ),
            GoRoute(
              path: 'edit/:${AppRoutes.templateIdParam}',
              name: AppRoutes.editTemplateName,
              builder: (context, state) {
                final templateId =
                    state.pathParameters[AppRoutes.templateIdParam]!;
                return PlaceholderScreen(
                    title: 'Modifier template $templateId');
              },
            ),
          ],
        ),

        // Route des statistiques
        GoRoute(
          path: AppRoutes.statistics,
          name: AppRoutes.statisticsName,
          builder: (context, state) =>
              const PlaceholderScreen(title: 'Statistiques'),
        ),

        // Routes des paramètres
        GoRoute(
          path: AppRoutes.settings,
          name: AppRoutes.settingsName,
          builder: (context, state) =>
              const PlaceholderScreen(title: 'Paramètres'),
          routes: [
            GoRoute(
              path: 'profile',
              name: AppRoutes.profileName,
              builder: (context, state) =>
                  const PlaceholderScreen(title: 'Profil'),
            ),
            GoRoute(
              path: 'preferences',
              name: AppRoutes.preferencesName,
              builder: (context, state) =>
                  const PlaceholderScreen(title: 'Préférences'),
            ),
            GoRoute(
              path: 'about',
              name: AppRoutes.aboutName,
              builder: (context, state) =>
                  const PlaceholderScreen(title: 'À propos'),
            ),
          ],
        ),
      ],

      // Gestion des erreurs de navigation
      errorBuilder: (context, state) =>
          ErrorScreen(error: state.error.toString()),

      // Redirection conditionnelle basée sur l'état de l'application
      redirect: (context, state) {
        // Obtient le provider des paramètres
        final settingsProvider = context.read<SettingsProvider>();
        final currentLocation = state.matchedLocation;

        // Si on est sur le splash, laisse passer
        if (currentLocation == AppRoutes.splash) {
          return null;
        }

        // Si l'onboarding n'est pas complété et qu'on n'est pas déjà sur l'onboarding
        if (settingsProvider.shouldShowOnboarding() &&
            currentLocation != AppRoutes.onboarding) {
          return AppRoutes.onboarding;
        }

        // Si l'onboarding est complété mais qu'on est encore sur l'onboarding
        if (!settingsProvider.shouldShowOnboarding() &&
            currentLocation == AppRoutes.onboarding) {
          return AppRoutes.dashboard;
        }

        // Sinon, laisse passer
        return null;
      },
    );
  }

  /// Méthodes de navigation utilitaires

  /// Navigue vers une route
  void go(String location) {
    router.go(location);
  }

  /// Navigue vers une route nommée
  void goNamed(String name,
      {Map<String, String>? pathParameters,
      Map<String, dynamic>? queryParameters}) {
    router.goNamed(name,
        pathParameters: pathParameters ?? {},
        queryParameters: queryParameters ?? {});
  }

  /// Pousse une nouvelle route
  void push(String location) {
    router.push(location);
  }

  /// Pousse une route nommée
  void pushNamed(String name,
      {Map<String, String>? pathParameters,
      Map<String, dynamic>? queryParameters}) {
    router.pushNamed(name,
        pathParameters: pathParameters ?? {},
        queryParameters: queryParameters ?? {});
  }

  /// Retourne à la route précédente
  void pop() {
    router.pop();
  }

  /// Remplace la route actuelle
  void pushReplacement(String location) {
    router.pushReplacement(location);
  }

  /// Navigue vers le dashboard
  void goToDashboard() {
    go(AppRoutes.dashboard);
  }

  /// Navigue vers l'onboarding
  void goToOnboarding() {
    go(AppRoutes.onboarding);
  }

  /// Navigue vers les paramètres
  void goToSettings() {
    go(AppRoutes.settings);
  }
}

/// Écran placeholder pour les routes non encore implémentées
class PlaceholderScreen extends StatelessWidget {
  final String title;

  const PlaceholderScreen({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.construction,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'Cette fonctionnalité sera implémentée prochainement',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => AppRouter.instance.goToDashboard(),
              child: const Text('Retour au Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Écran d'erreur pour les erreurs de navigation
class ErrorScreen extends StatelessWidget {
  final String error;

  const ErrorScreen({
    super.key,
    required this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Erreur'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            const Text(
              'Erreur de navigation',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              style: const TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => AppRouter.instance.goToDashboard(),
              child: const Text('Retour au Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Écran dashboard placeholder
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ProfitCalc'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => AppRouter.instance.goToSettings(),
          ),
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.dashboard,
              size: 64,
              color: Colors.blue,
            ),
            SizedBox(height: 16),
            Text(
              'Dashboard',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Bienvenue dans ProfitCalc !',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
