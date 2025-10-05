# ProfitCalc - Application de Calcul de Rentabilité

## 📋 Vue d'ensemble

**ProfitCalc** est une application mobile destinée aux petits entrepreneurs et commerçants (pâtissiers, artisans, cuisiniers, etc.) qui ont besoin de calculer précisément leur rentabilité et gérer leurs coûts de production.

---

## 🎯 Problématique

Les petits entrepreneurs font face à plusieurs défis :
- **Manque de visibilité** sur leurs coûts réels de production
- **Oubli des coûts cachés** : électricité, gaz, amortissement du matériel, temps de travail
- **Difficulté à fixer les prix** de vente de manière rentable
- **Absence de suivi** de la rentabilité de leurs commandes
- **Méconnaissance** du nombre de ventes nécessaires pour rentabiliser leurs investissements
- **Mauvaise gestion financière** malgré un chiffre d'affaires correct

### Exemple concret
Une pâtissière commande 40 gâteaux à 100 FCFA l'unité :
- Elle achète les ingrédients
- Paie l'électricité (~1000 FCFA par fournée)
- Utilise un four acheté 50 000 FCFA
- Passe plusieurs heures à préparer
- **Mais ne calcule pas si elle est vraiment rentable !**

---

## 💡 Solution

Une application mobile intuitive qui permet de :
1. **Calculer automatiquement** le coût de revient réel de chaque produit
2. **Visualiser** la rentabilité de chaque commande avant de l'accepter
3. **Suivre** l'amortissement des équipements
4. **Gérer** l'historique des commandes et analyser la performance
5. **Optimiser** les prix de vente selon la marge souhaitée

---

## 🛠️ Stack Technique

### Frontend
- **Framework** : Flutter (SDK stable)
- **Langage** : Dart
- **Gestion d'état** : Provider ou Riverpod
- **Navigation** : go_router

### Base de données
- **Locale** : Hive (principale) - rapide, léger, parfait pour le mobile
- **Alternative** : SQLite (si relations complexes nécessaires)
- **Stockage clé-valeur** : SharedPreferences (préférences utilisateur)

### Packages principaux
- `hive` & `hive_flutter` - Base de données locale
- `fl_chart` - Graphiques et visualisations
- `intl` - Formatage des devises et dates
- `uuid` - Génération d'identifiants uniques
- `path_provider` - Accès au système de fichiers

---

## 📱 Écrans & Features

### 1. **Splash Screen**
- Logo de l'application
- Animation de chargement
- Vérification de la première utilisation

### 2. **Onboarding** (première utilisation)
- Présentation des fonctionnalités (3-4 slides)
- Configuration initiale (devise, langue)

### 3. **Dashboard / Accueil**
**Features principales :**
- Résumé financier du mois en cours
  - Chiffre d'affaires
  - Bénéfice net
  - Nombre de commandes
- Statistiques rapides
  - Commande la plus rentable
  - Produit le plus vendu
- Graphique d'évolution (semaine/mois)
- Raccourcis vers actions principales
- Alertes/notifications (équipements bientôt rentabilisés)

### 4. **Nouvelle Commande**
**Formulaire en étapes :**

**Étape 1 : Informations générales**
- Nom du client (optionnel)
- Nom du produit
- Quantité à produire
- Date de livraison
- Poids par unité (optionnel)

**Étape 2 : Ingrédients/Matériaux**
- Liste dynamique d'ingrédients
  - Nom
  - Quantité
  - Unité (kg, g, L, unités)
  - Prix unitaire
- Total automatique
- Possibilité de sauvegarder des templates d'ingrédients

**Étape 3 : Coûts additionnels**
- Électricité/Gaz (montant fixe)
- Eau
- Transport/Livraison
- Emballage
- Autres frais divers

**Étape 4 : Temps & Équipement**
- Temps de préparation (heures)
- Coût horaire du travail (optionnel)
- Sélection des équipements utilisés (amortissement automatique)

**Étape 5 : Prix de vente**
- Prix de vente prévu par unité
- Calcul automatique de :
  - Coût de revient total
  - Coût de revient unitaire
  - Marge brute
  - Marge en pourcentage
  - Bénéfice net
- Suggestions de prix selon différentes marges (20%, 30%, 50%)

**Étape 6 : Récapitulatif**
- Vue complète de tous les calculs
- Validation et sauvegarde

### 5. **Mes Commandes**
**Features :**
- Liste de toutes les commandes (historique + en cours)
- Filtres :
  - Par statut (en cours, livrée, annulée)
  - Par date
  - Par rentabilité
- Recherche par client ou produit
- Tri (date, rentabilité, montant)
- Carte de commande affichant :
  - Nom client/produit
  - Date
  - Montant
  - Bénéfice
  - Badge de statut

**Actions :**
- Voir détails
- Modifier (si en cours)
- Dupliquer
- Supprimer
- Marquer comme livrée

### 6. **Détails Commande**
- Toutes les informations saisies
- Breakdown des coûts (graphique camembert)
- Timeline de la commande
- Possibilité d'ajouter des notes
- Export en PDF (optionnel)

### 7. **Mes Équipements**
**Liste des équipements :**
- Nom de l'équipement (Four, Mixeur, etc.)
- Prix d'achat
- Date d'achat
- Amortissement :
  - Montant déjà amorti
  - Montant restant
  - Pourcentage de rentabilisation
  - Nombre de commandes contributrices
- Barre de progression visuelle

**Actions :**
- Ajouter un nouvel équipement
- Modifier
- Voir l'historique d'utilisation
- Supprimer

**Calcul intelligent :**
L'application répartit automatiquement le coût de l'équipement sur les commandes où il est utilisé, permettant de voir quand l'investissement sera récupéré.

### 8. **Templates d'Ingrédients**
- Bibliothèque d'ingrédients fréquemment utilisés
- Possibilité de créer des recettes types
- Chaque template contient :
  - Liste d'ingrédients avec quantités
  - Coûts estimés
- Utilisation rapide lors de la création de commande

### 9. **Statistiques & Analyses**
**Graphiques et métriques :**
- Évolution du chiffre d'affaires (ligne)
- Répartition des dépenses (camembert)
- Top 5 des produits les plus rentables
- Top 5 des clients (si renseignés)
- Comparaison mensuelle
- Nombre de commandes par mois
- Marge moyenne

**Filtres temporels :**
- Cette semaine
- Ce mois
- 3 derniers mois
- 6 derniers mois
- Cette année
- Personnalisé

### 10. **Paramètres**
**Sections :**

**Profil**
- Nom de l'entreprise
- Logo (optionnel)
- Informations de contact

**Préférences**
- Devise (FCFA, EUR, USD, etc.)
- Langue (Français, Anglais)
- Thème (Clair, Sombre, Système)

**Configuration des calculs**
- Coût horaire par défaut du travail
- Marge bénéficiaire par défaut
- Mode d'amortissement des équipements

**Données**
- Sauvegarder une copie (export)
- Restaurer depuis une sauvegarde
- Réinitialiser l'application

**À propos**
- Version de l'application
- Crédits
- Conditions d'utilisation

---

## 📁 Structure du Projet Flutter

```
lib/
├── main.dart
├── app.dart
│
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_sizes.dart
│   │   ├── app_strings.dart
│   │   └── app_routes.dart
│   │
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── light_theme.dart
│   │   └── dark_theme.dart
│   │
│   ├── utils/
│   │   ├── currency_formatter.dart
│   │   ├── date_formatter.dart
│   │   ├── validators.dart
│   │   └── calculations.dart
│   │
│   └── extensions/
│       ├── string_extensions.dart
│       ├── datetime_extensions.dart
│       └── num_extensions.dart
│
├── data/
│   ├── models/
│   │   ├── order_model.dart
│   │   ├── ingredient_model.dart
│   │   ├── equipment_model.dart
│   │   ├── additional_cost_model.dart
│   │   └── template_model.dart
│   │
│   ├── repositories/
│   │   ├── order_repository.dart
│   │   ├── equipment_repository.dart
│   │   ├── template_repository.dart
│   │   └── settings_repository.dart
│   │
│   └── local/
│       ├── hive_service.dart
│       ├── boxes.dart
│       └── adapters/
│           ├── order_adapter.dart
│           ├── equipment_adapter.dart
│           └── ingredient_adapter.dart
│
├── domain/
│   ├── entities/
│   │   ├── order.dart
│   │   ├── ingredient.dart
│   │   ├── equipment.dart
│   │   └── cost_breakdown.dart
│   │
│   └── usecases/
│       ├── calculate_order_profitability.dart
│       ├── calculate_equipment_amortization.dart
│       ├── get_statistics.dart
│       └── export_order_pdf.dart
│
├── presentation/
│   ├── providers/
│   │   ├── order_provider.dart
│   │   ├── equipment_provider.dart
│   │   ├── template_provider.dart
│   │   ├── statistics_provider.dart
│   │   └── theme_provider.dart
│   │
│   ├── screens/
│   │   ├── splash/
│   │   │   └── splash_screen.dart
│   │   │
│   │   ├── onboarding/
│   │   │   ├── onboarding_screen.dart
│   │   │   └── widgets/
│   │   │       └── onboarding_page.dart
│   │   │
│   │   ├── dashboard/
│   │   │   ├── dashboard_screen.dart
│   │   │   └── widgets/
│   │   │       ├── summary_card.dart
│   │   │       ├── stats_graph.dart
│   │   │       └── quick_action_button.dart
│   │   │
│   │   ├── orders/
│   │   │   ├── orders_list_screen.dart
│   │   │   ├── order_details_screen.dart
│   │   │   ├── new_order/
│   │   │   │   ├── new_order_screen.dart
│   │   │   │   └── steps/
│   │   │   │       ├── general_info_step.dart
│   │   │   │       ├── ingredients_step.dart
│   │   │   │       ├── additional_costs_step.dart
│   │   │   │       ├── time_equipment_step.dart
│   │   │   │       ├── pricing_step.dart
│   │   │   │       └── summary_step.dart
│   │   │   │
│   │   │   └── widgets/
│   │   │       ├── order_card.dart
│   │   │       ├── filter_bottom_sheet.dart
│   │   │       └── cost_breakdown_chart.dart
│   │   │
│   │   ├── equipment/
│   │   │   ├── equipment_list_screen.dart
│   │   │   ├── equipment_details_screen.dart
│   │   │   ├── add_equipment_screen.dart
│   │   │   └── widgets/
│   │   │       ├── equipment_card.dart
│   │   │       └── amortization_progress.dart
│   │   │
│   │   ├── templates/
│   │   │   ├── templates_screen.dart
│   │   │   ├── add_template_screen.dart
│   │   │   └── widgets/
│   │   │       └── template_card.dart
│   │   │
│   │   ├── statistics/
│   │   │   ├── statistics_screen.dart
│   │   │   └── widgets/
│   │   │       ├── revenue_chart.dart
│   │   │       ├── expense_pie_chart.dart
│   │   │       └── top_products_list.dart
│   │   │
│   │   └── settings/
│   │       ├── settings_screen.dart
│   │       └── widgets/
│   │           └── settings_tile.dart
│   │
│   ├── widgets/
│   │   ├── common/
│   │   │   ├── custom_button.dart
│   │   │   ├── custom_text_field.dart
│   │   │   ├── custom_app_bar.dart
│   │   │   ├── loading_indicator.dart
│   │   │   └── empty_state.dart
│   │   │
│   │   └── shared/
│   │       ├── currency_input.dart
│   │       ├── date_picker.dart
│   │       └── confirmation_dialog.dart
│   │
│   └── navigation/
│       └── app_router.dart
│
└── l10n/
    ├── app_fr.arb
    └── app_en.arb
```

---

## 🗄️ Structure de la Base de Données (Hive)

### Box 1: Orders
```
Champs principaux :
- id (String, UUID)
- clientName (String, nullable)
- productName (String)
- quantity (int)
- unitWeight (double, nullable)
- deliveryDate (DateTime)
- status (enum: pending, completed, cancelled)
- createdAt (DateTime)

Coûts :
- ingredients (List<Ingredient>)
- additionalCosts (List<AdditionalCost>)
- equipmentUsed (List<String> - IDs des équipements)
- laborHours (double)
- laborCostPerHour (double)

Prix :
- unitPrice (double)
- totalRevenue (double)
- totalCost (double)
- netProfit (double)
- profitMargin (double)

Notes :
- notes (String, nullable)
```

### Box 2: Equipment
```
- id (String, UUID)
- name (String)
- purchasePrice (double)
- purchaseDate (DateTime)
- amortizedAmount (double)
- usageCount (int)
- orderIds (List<String>)
```

### Box 3: Templates
```
- id (String, UUID)
- name (String)
- ingredients (List<Ingredient>)
- estimatedCost (double)
- createdAt (DateTime)
```

### Box 4: Settings
```
- currency (String)
- language (String)
- theme (String)
- defaultLaborCost (double)
- defaultProfitMargin (double)
- isFirstLaunch (bool)
```

### Modèles imbriqués

**Ingredient:**
- name (String)
- quantity (double)
- unit (String)
- unitPrice (double)
- totalPrice (double)

**AdditionalCost:**
- name (String)
- amount (double)
- category (enum: electricity, transport, packaging, other)

---

## 🎨 Principes de Design

### Interface utilisateur
- Design moderne et épuré
- Priorité à la lisibilité des chiffres et données financières
- Utilisation de couleurs pour différencier profits/pertes
- Icônes intuitives
- Navigation fluide

### Couleurs suggérées
- **Primaire** : Bleu professionnel (#2196F3)
- **Succès** : Vert (#4CAF50) - profits, gains
- **Danger** : Rouge (#F44336) - pertes, alertes
- **Warning** : Orange (#FF9800) - attention
- **Neutre** : Gris (#757575)

### Typographie
- Grands chiffres pour les montants importants
- Hiérarchie claire entre titres, sous-titres et corps
- Police lisible (Roboto, Inter, ou SF Pro)

---

## 🚀 Features Futures (V2)

- Mode multi-utilisateurs (équipe)
- Synchronisation cloud
- Export comptable (Excel, CSV)
- Gestion des stocks d'ingrédients
- Rappels et notifications pour commandes
- Mode comparaison (simuler différents scénarios de prix)
- Intégration paiement mobile
- QR code pour partager une commande
- Mode fournisseur (suivre les achats récurrents)

---

## 📊 Calculs Principaux

### Coût de Revient Total
```
Coût Total = 
  Σ(Ingrédients) + 
  Σ(Coûts additionnels) + 
  (Heures × Coût horaire) + 
  Σ(Amortissement équipements)
```

### Coût de Revient Unitaire
```
Coût Unitaire = Coût Total / Quantité
```

### Bénéfice Net
```
Bénéfice Net = (Prix de vente × Quantité) - Coût Total
```

### Marge Bénéficiaire
```
Marge % = (Bénéfice Net / Coût Total) × 100
```

### Amortissement Équipement
```
Amortissement par commande = 
  Prix équipement / Nombre total de commandes prévues

OU distribution proportionnelle sur chaque utilisation
```

---

## ✅ Priorités de Développement

### Phase 1 (MVP)
1. Configuration Hive et modèles de données
2. Dashboard basique
3. Création de commande complète
4. Liste et détails des commandes
5. Gestion des équipements
6. Calculs de rentabilité

### Phase 2
1. Templates d'ingrédients
2. Statistiques et graphiques
3. Filtres et recherche avancés
4. Export de données

### Phase 3
1. Thème sombre
2. Multilingue
3. Onboarding
4. Optimisations UI/UX

---

## 📝 Notes Importantes

- **Fonctionnement hors ligne** : Toutes les données sont stockées localement
- **Pas d'authentification** nécessaire (application personnelle)
- **Backup manuel** : L'utilisateur peut exporter ses données
- **Performance** : Optimiser pour les appareils d'entrée de gamme
- **Accessibilité** : Interface adaptée aux petits écrans (5 pouces minimum)

---

*Cette spécification est évolutive et peut être ajustée selon les retours utilisateurs et les contraintes techniques rencontrées.*