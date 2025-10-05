import '../constants/app_strings.dart';

/// Classe utilitaire pour la validation des données
class Validators {
  Validators._();

  /// Valide qu'un champ n'est pas vide
  static String? required(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return fieldName != null 
          ? '$fieldName est obligatoire'
          : AppStrings.errorRequired;
    }
    return null;
  }

  /// Valide qu'une valeur est un nombre valide
  static String? number(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return null; // Optionnel si pas de required
    }
    
    if (double.tryParse(value.trim()) == null) {
      return fieldName != null
          ? '$fieldName doit être un nombre valide'
          : AppStrings.errorInvalidNumber;
    }
    return null;
  }

  /// Valide qu'une valeur est un nombre positif
  static String? positiveNumber(String? value, [String? fieldName]) {
    final numberError = number(value, fieldName);
    if (numberError != null) return numberError;
    
    if (value != null && value.trim().isNotEmpty) {
      final numValue = double.parse(value.trim());
      if (numValue <= 0) {
        return fieldName != null
            ? '$fieldName doit être supérieur à 0'
            : 'La valeur doit être supérieure à 0';
      }
    }
    return null;
  }

  /// Valide qu'une valeur est un nombre positif ou zéro
  static String? nonNegativeNumber(String? value, [String? fieldName]) {
    final numberError = number(value, fieldName);
    if (numberError != null) return numberError;
    
    if (value != null && value.trim().isNotEmpty) {
      final numValue = double.parse(value.trim());
      if (numValue < 0) {
        return fieldName != null
            ? '$fieldName ne peut pas être négatif'
            : 'La valeur ne peut pas être négative';
      }
    }
    return null;
  }

  /// Valide qu'une valeur est un entier valide
  static String? integer(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return null; // Optionnel si pas de required
    }
    
    if (int.tryParse(value.trim()) == null) {
      return fieldName != null
          ? '$fieldName doit être un nombre entier'
          : 'Veuillez saisir un nombre entier';
    }
    return null;
  }

  /// Valide qu'une valeur est un entier positif
  static String? positiveInteger(String? value, [String? fieldName]) {
    final intError = integer(value, fieldName);
    if (intError != null) return intError;
    
    if (value != null && value.trim().isNotEmpty) {
      final intValue = int.parse(value.trim());
      if (intValue <= 0) {
        return fieldName != null
            ? '$fieldName doit être supérieur à 0'
            : 'La valeur doit être supérieure à 0';
      }
    }
    return null;
  }

  /// Valide une adresse email
  static String? email(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return null; // Optionnel si pas de required
    }
    
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    
    if (!emailRegex.hasMatch(value.trim())) {
      return fieldName != null
          ? '$fieldName n\'est pas valide'
          : AppStrings.errorInvalidEmail;
    }
    return null;
  }

  /// Valide la longueur minimale d'un texte
  static String? minLength(String? value, int minLength, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return null; // Optionnel si pas de required
    }
    
    if (value.trim().length < minLength) {
      return fieldName != null
          ? '$fieldName doit contenir au moins $minLength caractères'
          : 'Minimum $minLength caractères requis';
    }
    return null;
  }

  /// Valide la longueur maximale d'un texte
  static String? maxLength(String? value, int maxLength, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return null; // Optionnel si pas de required
    }
    
    if (value.trim().length > maxLength) {
      return fieldName != null
          ? '$fieldName ne peut pas dépasser $maxLength caractères'
          : 'Maximum $maxLength caractères autorisés';
    }
    return null;
  }

  /// Valide qu'une valeur est dans une plage donnée
  static String? range(String? value, double min, double max, [String? fieldName]) {
    final numberError = number(value, fieldName);
    if (numberError != null) return numberError;
    
    if (value != null && value.trim().isNotEmpty) {
      final numValue = double.parse(value.trim());
      if (numValue < min || numValue > max) {
        return fieldName != null
            ? '$fieldName doit être entre $min et $max'
            : 'La valeur doit être entre $min et $max';
      }
    }
    return null;
  }

  /// Combine plusieurs validateurs
  static String? Function(String?) combine(List<String? Function(String?)> validators) {
    return (String? value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) return error;
      }
      return null;
    };
  }

  /// Validateurs spécifiques à l'application

  /// Valide un nom de produit
  static String? productName(String? value) {
    return combine([
      (v) => required(v, 'Le nom du produit'),
      (v) => minLength(v, 2, 'Le nom du produit'),
      (v) => maxLength(v, 100, 'Le nom du produit'),
    ])(value);
  }

  /// Valide un nom de client
  static String? clientName(String? value) {
    return combine([
      (v) => minLength(v, 2, 'Le nom du client'),
      (v) => maxLength(v, 100, 'Le nom du client'),
    ])(value);
  }

  /// Valide une quantité
  static String? quantity(String? value) {
    return combine([
      (v) => required(v, 'La quantité'),
      (v) => positiveInteger(v, 'La quantité'),
    ])(value);
  }

  /// Valide un prix
  static String? price(String? value) {
    return combine([
      (v) => required(v, 'Le prix'),
      (v) => positiveNumber(v, 'Le prix'),
    ])(value);
  }

  /// Valide un coût (peut être zéro)
  static String? cost(String? value) {
    return combine([
      (v) => required(v, 'Le coût'),
      (v) => nonNegativeNumber(v, 'Le coût'),
    ])(value);
  }

  /// Valide un nom d'équipement
  static String? equipmentName(String? value) {
    return combine([
      (v) => required(v, 'Le nom de l\'équipement'),
      (v) => minLength(v, 2, 'Le nom de l\'équipement'),
      (v) => maxLength(v, 100, 'Le nom de l\'équipement'),
    ])(value);
  }

  /// Valide un nom d'ingrédient
  static String? ingredientName(String? value) {
    return combine([
      (v) => required(v, 'Le nom de l\'ingrédient'),
      (v) => minLength(v, 2, 'Le nom de l\'ingrédient'),
      (v) => maxLength(v, 50, 'Le nom de l\'ingrédient'),
    ])(value);
  }

  /// Valide une unité de mesure
  static String? unit(String? value) {
    return combine([
      (v) => required(v, 'L\'unité'),
      (v) => minLength(v, 1, 'L\'unité'),
      (v) => maxLength(v, 20, 'L\'unité'),
    ])(value);
  }
}
