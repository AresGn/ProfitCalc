import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../navigation/app_router.dart';
import '../../../presentation/providers/settings_provider.dart';
import '../../../presentation/widgets/common/custom_button.dart';
import 'widgets/onboarding_page.dart';
import 'widgets/language_currency_setup.dart';

/// Écran d'onboarding avec 4 pages
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isLoading = false;

  // Configuration temporaire pour la dernière page
  String _selectedCurrency = 'FCFA';
  String _selectedLanguage = 'fr';

  @override
  void initState() {
    super.initState();
    _loadCurrentSettings();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  /// Charge les paramètres actuels
  void _loadCurrentSettings() {
    final settingsProvider = context.read<SettingsProvider>();
    setState(() {
      _selectedCurrency = settingsProvider.currency;
      _selectedLanguage = settingsProvider.language;
    });
  }

  /// Navigue vers la page suivante
  void _nextPage() {
    if (_currentPage < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: AppSizes.animationMedium),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  /// Navigue vers la page précédente
  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: AppSizes.animationMedium),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Passe directement à la dernière page
  void _skipToLastPage() {
    _pageController.animateToPage(
      3,
      duration: const Duration(milliseconds: AppSizes.animationMedium),
      curve: Curves.easeInOut,
    );
  }

  /// Complète l'onboarding
  Future<void> _completeOnboarding() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final settingsProvider = context.read<SettingsProvider>();

      // Sauvegarde les paramètres sélectionnés
      await settingsProvider.setupCurrencyAndLanguage(
        currency: _selectedCurrency,
        language: _selectedLanguage,
      );

      // Marque l'onboarding comme terminé
      await settingsProvider.completeOnboarding();

      // Navigue vers le dashboard
      if (mounted) {
        AppRouter.instance.goToDashboard();
      }
    } catch (e) {
      print('❌ Erreur lors de la finalisation de l\'onboarding: $e');

      // Affiche un message d'erreur
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Erreur lors de la sauvegarde des paramètres'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Barre de progression et bouton skip
            _buildTopBar(),

            // Contenu des pages
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                children: [
                  // Page 1: Bienvenue
                  const OnboardingPage(
                    title: AppStrings.welcomeTitle,
                    description: AppStrings.welcomeDescription,
                    icon: Icons.calculate,
                    iconColor: AppColors.primary,
                  ),

                  // Page 2: Calculer les coûts
                  const OnboardingPage(
                    title: AppStrings.calculateCostsTitle,
                    description: AppStrings.calculateCostsDescription,
                    icon: Icons.receipt_long,
                    iconColor: AppColors.success,
                  ),

                  // Page 3: Analyser la rentabilité
                  const OnboardingPage(
                    title: AppStrings.analyzeProfitTitle,
                    description: AppStrings.analyzeProfitDescription,
                    icon: Icons.trending_up,
                    iconColor: AppColors.warning,
                  ),

                  // Page 4: Configuration
                  OnboardingPage(
                    title: AppStrings.quickSetupTitle,
                    description: AppStrings.quickSetupDescription,
                    icon: Icons.settings,
                    iconColor: AppColors.info,
                    isLastPage: true,
                    customContent: LanguageCurrencySetup(
                      selectedCurrency: _selectedCurrency,
                      selectedLanguage: _selectedLanguage,
                      onCurrencyChanged: (currency) {
                        setState(() {
                          _selectedCurrency = currency;
                        });
                      },
                      onLanguageChanged: (language) {
                        setState(() {
                          _selectedLanguage = language;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Boutons de navigation
            _buildBottomNavigation(),
          ],
        ),
      ),
    );
  }

  /// Construit la barre supérieure avec progression et bouton skip
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      child: Row(
        children: [
          // Indicateur de progression
          Expanded(
            child: LinearProgressIndicator(
              value: (_currentPage + 1) / 4,
              backgroundColor: AppColors.grey200,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),

          const SizedBox(width: AppSizes.paddingMd),

          // Bouton Skip (sauf sur la dernière page)
          if (_currentPage < 3)
            CustomButton.text(
              text: AppStrings.skip,
              onPressed: _skipToLastPage,
              size: CustomButtonSize.small,
            ),
        ],
      ),
    ).animate().fadeIn(
          duration: const Duration(milliseconds: AppSizes.animationMedium),
        );
  }

  /// Construit la navigation en bas
  Widget _buildBottomNavigation() {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingLg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Indicateurs de page (dots)
          _buildPageIndicators(),

          const SizedBox(height: AppSizes.paddingMd),

          // Boutons de navigation
          Row(
            children: [
              // Bouton Retour
              if (_currentPage > 0)
                Expanded(
                  child: CustomButton.outline(
                    text: AppStrings.back,
                    onPressed: _previousPage,
                    icon: Icons.arrow_back,
                    size: CustomButtonSize.medium,
                  ),
                )
              else
                const Expanded(child: SizedBox.shrink()),

              if (_currentPage > 0) const SizedBox(width: AppSizes.paddingMd),

              // Bouton Suivant/Commencer
              Expanded(
                child: CustomButton.primary(
                  text: _currentPage == 3 ? AppStrings.start : AppStrings.next,
                  onPressed: _nextPage,
                  icon: _currentPage == 3 ? Icons.check : Icons.arrow_forward,
                  isLoading: _isLoading,
                  size: CustomButtonSize.medium,
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().slideY(
          begin: 1,
          end: 0,
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 200),
        );
  }

  /// Construit les indicateurs de page
  Widget _buildPageIndicators() {
    return Row(
      children: List.generate(4, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: AppSizes.animationFast),
          margin: const EdgeInsets.symmetric(horizontal: AppSizes.paddingXs),
          width: _currentPage == index ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color:
                _currentPage == index ? AppColors.primary : AppColors.grey300,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
