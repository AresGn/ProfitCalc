import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/theme/text_styles.dart';

/// Widget réutilisable pour une page d'onboarding
class OnboardingPage extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color? iconColor;
  final Widget? customContent;
  final bool isLastPage;

  const OnboardingPage({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    this.iconColor,
    this.customContent,
    this.isLastPage = false,
  });

  @override
  Widget build(BuildContext context) {
    // Si c'est la dernière page avec du contenu personnalisé, utilise un layout scrollable
    if (isLastPage && customContent != null) {
      return _buildScrollableLayout();
    }

    // Layout normal pour les autres pages
    return _buildNormalLayout();
  }

  /// Layout normal pour les pages sans contenu personnalisé
  Widget _buildNormalLayout() {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.paddingXl),
      child: Column(
        children: [
          // Espace flexible en haut
          const Spacer(flex: 1),

          // Illustration/Icône
          _buildIllustration(),

          const SizedBox(height: AppSizes.paddingXxl),

          // Titre
          _buildTitle(),

          const SizedBox(height: AppSizes.paddingLg),

          // Description
          _buildDescription(),

          // Espace flexible en bas
          const Spacer(flex: 2),
        ],
      ),
    );
  }

  /// Layout scrollable pour la dernière page avec contenu personnalisé
  Widget _buildScrollableLayout() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSizes.paddingXl),
      child: Column(
        children: [
          const SizedBox(height: AppSizes.paddingLg),

          // Illustration/Icône (plus petite)
          _buildIllustration(isCompact: true),

          const SizedBox(height: AppSizes.paddingXl),

          // Titre
          _buildTitle(),

          const SizedBox(height: AppSizes.paddingMd),

          // Description
          _buildDescription(),

          // Contenu personnalisé
          if (customContent != null) ...[
            const SizedBox(height: AppSizes.paddingXl),
            customContent!,
          ],

          // Espace en bas pour éviter que le contenu soit caché par les boutons
          const SizedBox(height: AppSizes.paddingXxl * 2),
        ],
      ),
    );
  }

  /// Construit l'illustration de la page
  Widget _buildIllustration({bool isCompact = false}) {
    final size = isCompact
        ? AppSizes.onboardingImageHeight * 0.7
        : AppSizes.onboardingImageHeight;
    final iconSize = isCompact ? AppSizes.iconXxl : AppSizes.iconXxl * 1.5;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: (iconColor ?? AppColors.primary).withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSizes.radiusXl),
        border: Border.all(
          color: (iconColor ?? AppColors.primary).withOpacity(0.2),
          width: 2,
        ),
      ),
      child: Icon(
        icon,
        size: iconSize,
        color: iconColor ?? AppColors.primary,
      ),
    )
        .animate()
        .scale(
          duration: const Duration(milliseconds: AppSizes.animationSlow),
          curve: Curves.elasticOut,
        )
        .fadeIn(
          duration: const Duration(milliseconds: AppSizes.animationMedium),
        );
  }

  /// Construit le titre de la page
  Widget _buildTitle() {
    return Text(
      title,
      style: AppTextStyles.onboardingTitle,
      textAlign: TextAlign.center,
    )
        .animate()
        .fadeIn(
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 200),
        )
        .slideY(
          begin: 0.3,
          end: 0,
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 200),
        );
  }

  /// Construit la description de la page
  Widget _buildDescription() {
    return Text(
      description,
      style: AppTextStyles.onboardingDescription,
      textAlign: TextAlign.center,
    )
        .animate()
        .fadeIn(
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 400),
        )
        .slideY(
          begin: 0.3,
          end: 0,
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 400),
        );
  }
}
