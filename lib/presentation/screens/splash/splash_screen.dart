import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/text_styles.dart';
import '../../../navigation/app_router.dart';
import '../../../presentation/providers/settings_provider.dart';
import '../../../data/local/hive_service.dart';

/// Écran de démarrage de l'application
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _loadingController;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoOpacityAnimation;

  bool _isInitialized = false;
  String _statusMessage = AppStrings.initializing;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    // Différer l'initialisation après la phase de build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeApp();
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _loadingController.dispose();
    super.dispose();
  }

  /// Initialise les animations
  void _initializeAnimations() {
    // Animation du logo
    _logoController = AnimationController(
      duration: const Duration(milliseconds: AppSizes.animationSlow),
      vsync: this,
    );

    _logoScaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    ));

    _logoOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeIn,
    ));

    // Animation de chargement
    _loadingController = AnimationController(
      duration: const Duration(milliseconds: AppSizes.animationVerySlow),
      vsync: this,
    );

    // Démarre les animations
    _logoController.forward();
    _loadingController.repeat();
  }

  /// Initialise l'application
  Future<void> _initializeApp() async {
    try {
      // Étape 1: Initialiser Hive
      setState(() {
        _statusMessage = 'Initialisation de la base de données...';
      });

      if (!HiveService.instance.isInitialized) {
        await HiveService.instance.init();
      }

      // Étape 2: Initialiser le provider des paramètres
      setState(() {
        _statusMessage = 'Chargement des paramètres...';
      });

      if (mounted) {
        final settingsProvider = context.read<SettingsProvider>();
        await settingsProvider.init();
      }

      // Étape 3: Attendre un minimum de temps pour l'expérience utilisateur
      setState(() {
        _statusMessage = AppStrings.loading;
      });

      await Future.delayed(const Duration(milliseconds: 1000));

      // Étape 4: Marquer comme initialisé
      setState(() {
        _isInitialized = true;
        _statusMessage = 'Prêt !';
      });

      // Étape 5: Naviguer vers l'écran approprié après un court délai
      await Future.delayed(const Duration(milliseconds: 500));

      if (mounted) {
        _navigateToNextScreen();
      }
    } catch (e) {
      print('❌ Erreur lors de l\'initialisation: $e');

      setState(() {
        _statusMessage = 'Erreur d\'initialisation';
      });

      // En cas d'erreur, attendre un peu puis naviguer quand même
      await Future.delayed(const Duration(milliseconds: 2000));

      if (mounted) {
        _navigateToNextScreen();
      }
    }
  }

  /// Navigue vers l'écran suivant basé sur l'état de l'application
  void _navigateToNextScreen() {
    if (!mounted) return;

    final settingsProvider = context.read<SettingsProvider>();

    if (settingsProvider.shouldShowOnboarding()) {
      AppRouter.instance.goToOnboarding();
    } else {
      AppRouter.instance.goToDashboard();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Espace flexible en haut
              const Spacer(flex: 2),

              // Logo et titre de l'application
              _buildLogo(),

              const SizedBox(height: AppSizes.paddingXl),

              // Titre de l'application
              _buildAppTitle(),

              const SizedBox(height: AppSizes.paddingSm),

              // Description
              _buildAppDescription(),

              // Espace flexible au milieu
              const Spacer(flex: 2),

              // Indicateur de chargement et statut
              _buildLoadingSection(),

              // Espace en bas
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }

  /// Construit le logo de l'application
  Widget _buildLogo() {
    return AnimatedBuilder(
      animation: _logoController,
      builder: (context, child) {
        return Transform.scale(
          scale: _logoScaleAnimation.value,
          child: Opacity(
            opacity: _logoOpacityAnimation.value,
            child: Container(
              width: AppSizes.splashLogoSize,
              height: AppSizes.splashLogoSize,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppSizes.radiusXl),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                Icons.calculate,
                size: AppSizes.iconXxl,
                color: AppColors.white,
              ),
            ),
          ),
        );
      },
    );
  }

  /// Construit le titre de l'application
  Widget _buildAppTitle() {
    return Text(
      AppStrings.appName,
      style: AppTextStyles.headlineLarge.copyWith(
        color: AppColors.primary,
        fontWeight: FontWeight.bold,
      ),
    )
        .animate()
        .fadeIn(
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 300),
        )
        .slideY(
          begin: 0.3,
          end: 0,
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 300),
        );
  }

  /// Construit la description de l'application
  Widget _buildAppDescription() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingXl),
      child: Text(
        AppStrings.appDescription,
        style: AppTextStyles.bodyLarge.copyWith(
          color: AppColors.textSecondary,
        ),
        textAlign: TextAlign.center,
      ),
    )
        .animate()
        .fadeIn(
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 600),
        )
        .slideY(
          begin: 0.3,
          end: 0,
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 600),
        );
  }

  /// Construit la section de chargement
  Widget _buildLoadingSection() {
    return Column(
      children: [
        // Indicateur de progression circulaire
        AnimatedBuilder(
          animation: _loadingController,
          builder: (context, child) {
            return Transform.rotate(
              angle: _loadingController.value * 2 * 3.14159,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.3),
                    width: 3,
                  ),
                ),
                child: Container(
                  margin: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, Colors.transparent],
                      stops: [0.0, 0.5],
                    ),
                  ),
                ),
              ),
            );
          },
        ),

        const SizedBox(height: AppSizes.paddingMd),

        // Message de statut
        AnimatedSwitcher(
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          child: Text(
            _statusMessage,
            key: ValueKey(_statusMessage),
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ),

        // Indicateur de progression si initialisé
        if (_isInitialized) ...[
          const SizedBox(height: AppSizes.paddingSm),
          const Icon(
            Icons.check_circle,
            color: AppColors.success,
            size: AppSizes.iconMd,
          ).animate().scale(
                duration:
                    const Duration(milliseconds: AppSizes.animationMedium),
              ),
        ],
      ],
    ).animate().fadeIn(
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 900),
        );
  }
}
