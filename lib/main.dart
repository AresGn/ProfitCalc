import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app.dart';
import 'data/local/hive_service.dart';
import 'navigation/app_router.dart';

/// Point d'entrée principal de l'application
void main() async {
  // S'assure que les widgets Flutter sont initialisés
  WidgetsFlutterBinding.ensureInitialized();

  // Configuration de l'orientation (portrait uniquement pour l'instant)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Configuration de la barre de statut
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // Initialise Hive avant de lancer l'application
  try {
    print('🚀 Initialisation de ProfitCalc...');

    // Initialise le service Hive
    await HiveService.instance.init();
    print('✅ Hive initialisé avec succès');

    // Initialise le routeur
    AppRouter.instance.init();
    print('✅ Routeur initialisé avec succès');

    print('🎉 ProfitCalc prêt à démarrer !');
  } catch (e) {
    print('❌ Erreur lors de l\'initialisation: $e');
    // Continue quand même le lancement de l'application
    // L'erreur sera gérée dans le SplashScreen
  }

  // Lance l'application
  runApp(const ProfitCalcApp());
}
