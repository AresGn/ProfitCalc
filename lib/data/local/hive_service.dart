import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import '../models/settings_model.dart';
import 'boxes.dart';

/// Service pour gérer l'initialisation et les opérations Hive
class HiveService {
  static HiveService? _instance;
  static HiveService get instance => _instance ??= HiveService._();
  
  HiveService._();

  /// Indique si Hive a été initialisé
  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  /// Initialise Hive et enregistre les adapters
  Future<void> init() async {
    if (_isInitialized) return;

    try {
      // Initialise Hive Flutter
      await Hive.initFlutter();

      // Obtient le répertoire des documents pour le stockage
      final appDocumentDir = await getApplicationDocumentsDirectory();
      Hive.init(appDocumentDir.path);

      // Enregistre les adapters Hive
      await _registerAdapters();

      // Ouvre les boxes nécessaires
      await _openBoxes();

      _isInitialized = true;
      print('✅ HiveService initialisé avec succès');
    } catch (e) {
      print('❌ Erreur lors de l\'initialisation de HiveService: $e');
      rethrow;
    }
  }

  /// Enregistre tous les adapters Hive
  Future<void> _registerAdapters() async {
    try {
      // Enregistre l'adapter pour SettingsModel
      if (!Hive.isAdapterRegistered(0)) {
        Hive.registerAdapter(SettingsModelAdapter());
      }

      print('✅ Adapters Hive enregistrés');
    } catch (e) {
      print('❌ Erreur lors de l\'enregistrement des adapters: $e');
      rethrow;
    }
  }

  /// Ouvre toutes les boxes nécessaires
  Future<void> _openBoxes() async {
    try {
      // Ouvre la box des paramètres
      if (!Hive.isBoxOpen(HiveBoxes.settings)) {
        await Hive.openBox<SettingsModel>(HiveBoxes.settings);
      }

      // Ouvre les autres boxes (pour l'instant en tant que boxes génériques)
      for (final boxName in HiveBoxes.allBoxes) {
        if (boxName != HiveBoxes.settings && !Hive.isBoxOpen(boxName)) {
          await Hive.openBox(boxName);
        }
      }

      print('✅ Boxes Hive ouvertes');
    } catch (e) {
      print('❌ Erreur lors de l\'ouverture des boxes: $e');
      rethrow;
    }
  }

  /// Obtient la box des paramètres
  Box<SettingsModel> get settingsBox {
    if (!_isInitialized) {
      throw Exception('HiveService n\'est pas initialisé. Appelez init() d\'abord.');
    }
    return Hive.box<SettingsModel>(HiveBoxes.settings);
  }

  /// Obtient une box générique par son nom
  Box getBox(String boxName) {
    if (!_isInitialized) {
      throw Exception('HiveService n\'est pas initialisé. Appelez init() d\'abord.');
    }
    return Hive.box(boxName);
  }

  /// Ferme toutes les boxes ouvertes
  Future<void> closeBoxes() async {
    try {
      await Hive.close();
      _isInitialized = false;
      print('✅ Boxes Hive fermées');
    } catch (e) {
      print('❌ Erreur lors de la fermeture des boxes: $e');
      rethrow;
    }
  }

  /// Supprime toutes les données (pour les tests ou la réinitialisation)
  Future<void> clearAllData() async {
    try {
      for (final boxName in HiveBoxes.allBoxes) {
        if (Hive.isBoxOpen(boxName)) {
          final box = Hive.box(boxName);
          await box.clear();
        }
      }
      print('✅ Toutes les données Hive supprimées');
    } catch (e) {
      print('❌ Erreur lors de la suppression des données: $e');
      rethrow;
    }
  }

  /// Supprime une box spécifique
  Future<void> deleteBox(String boxName) async {
    try {
      if (Hive.isBoxOpen(boxName)) {
        final box = Hive.box(boxName);
        await box.deleteFromDisk();
      }
      print('✅ Box $boxName supprimée');
    } catch (e) {
      print('❌ Erreur lors de la suppression de la box $boxName: $e');
      rethrow;
    }
  }

  /// Obtient des informations sur l'état des boxes
  Map<String, dynamic> getBoxesInfo() {
    final info = <String, dynamic>{};
    
    for (final boxName in HiveBoxes.allBoxes) {
      if (Hive.isBoxOpen(boxName)) {
        final box = Hive.box(boxName);
        info[boxName] = {
          'isOpen': true,
          'length': box.length,
          'keys': box.keys.toList(),
        };
      } else {
        info[boxName] = {
          'isOpen': false,
          'length': 0,
          'keys': [],
        };
      }
    }
    
    return info;
  }

  /// Sauvegarde les données dans un fichier (pour l'export)
  Future<String> exportData() async {
    try {
      final data = <String, dynamic>{};
      
      for (final boxName in HiveBoxes.allBoxes) {
        if (Hive.isBoxOpen(boxName)) {
          final box = Hive.box(boxName);
          data[boxName] = box.toMap();
        }
      }
      
      // Ici, vous pourriez sérialiser les données en JSON
      // et les sauvegarder dans un fichier
      print('✅ Données exportées');
      return 'Export réussi'; // Retourner le chemin du fichier
    } catch (e) {
      print('❌ Erreur lors de l\'export: $e');
      rethrow;
    }
  }

  /// Restaure les données depuis un fichier (pour l'import)
  Future<void> importData(Map<String, dynamic> data) async {
    try {
      for (final entry in data.entries) {
        final boxName = entry.key;
        final boxData = entry.value as Map;
        
        if (HiveBoxes.allBoxes.contains(boxName) && Hive.isBoxOpen(boxName)) {
          final box = Hive.box(boxName);
          await box.clear();
          await box.putAll(boxData);
        }
      }
      
      print('✅ Données importées');
    } catch (e) {
      print('❌ Erreur lors de l\'import: $e');
      rethrow;
    }
  }
}
