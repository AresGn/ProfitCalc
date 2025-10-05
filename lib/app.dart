import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'navigation/app_router.dart';
import 'presentation/providers/settings_provider.dart';

/// Widget principal de l'application
class ProfitCalcApp extends StatelessWidget {
  const ProfitCalcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Provider pour les paramètres
        ChangeNotifierProvider(
          create: (context) => SettingsProvider(),
        ),

        // Ici, nous ajouterons d'autres providers dans les phases suivantes
        // ChangeNotifierProvider(create: (context) => OrderProvider()),
        // ChangeNotifierProvider(create: (context) => EquipmentProvider()),
        // etc.
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settingsProvider, child) {
          return MaterialApp.router(
            // Configuration de base
            title: AppStrings.appName,
            debugShowCheckedModeBanner: false,

            // Thème
            theme: AppTheme.lightTheme,
            // TODO: Implémenter le thème sombre dans une phase ultérieure
            // darkTheme: AppTheme.darkTheme,
            // themeMode: _getThemeMode(settingsProvider.theme),

            // Configuration du routeur
            routerConfig: AppRouter.instance.router,

            // Configuration de localisation (pour les phases futures)
            // locale: Locale(settingsProvider.language),
            // localizationsDelegates: const [
            //   GlobalMaterialLocalizations.delegate,
            //   GlobalWidgetsLocalizations.delegate,
            //   GlobalCupertinoLocalizations.delegate,
            // ],
            // supportedLocales: const [
            //   Locale('fr', ''), // Français
            //   Locale('en', ''), // Anglais
            // ],

            // Builder pour gérer les erreurs globales
            builder: (context, child) {
              // Configuration globale des erreurs
              ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
                return _buildErrorWidget(errorDetails);
              };

              return child ?? const SizedBox.shrink();
            },
          );
        },
      ),
    );
  }

  /// Construit un widget d'erreur personnalisé
  Widget _buildErrorWidget(FlutterErrorDetails errorDetails) {
    return Material(
      child: Container(
        color: Colors.red.shade100,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 48,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            const Text(
              'Une erreur s\'est produite',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              errorDetails.exception.toString(),
              style: const TextStyle(
                fontSize: 14,
                color: Colors.red,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Redémarre l'application ou navigue vers l'écran principal
                AppRouter.instance.goToDashboard();
              },
              child: const Text('Retour à l\'accueil'),
            ),
          ],
        ),
      ),
    );
  }
}
