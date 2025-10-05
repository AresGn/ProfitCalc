import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/text_styles.dart';

/// Widget pour la configuration de la langue et de la devise
class LanguageCurrencySetup extends StatefulWidget {
  final String selectedCurrency;
  final String selectedLanguage;
  final Function(String) onCurrencyChanged;
  final Function(String) onLanguageChanged;

  const LanguageCurrencySetup({
    super.key,
    required this.selectedCurrency,
    required this.selectedLanguage,
    required this.onCurrencyChanged,
    required this.onLanguageChanged,
  });

  @override
  State<LanguageCurrencySetup> createState() => _LanguageCurrencySetupState();
}

class _LanguageCurrencySetupState extends State<LanguageCurrencySetup> {
  // Devises disponibles
  final List<Map<String, String>> _currencies = [
    {'code': 'FCFA', 'name': 'Franc CFA', 'flag': '🇨🇮'},
    {'code': 'XOF', 'name': 'Franc CFA (XOF)', 'flag': '🇸🇳'},
    {'code': 'XAF', 'name': 'Franc CFA (XAF)', 'flag': '🇨🇲'},
    {'code': 'GNF', 'name': 'Franc Guinéen', 'flag': '🇬🇳'},
    {'code': 'EUR', 'name': 'Euro', 'flag': '🇪🇺'},
    {'code': 'USD', 'name': 'Dollar US', 'flag': '🇺🇸'},
  ];

  // Langues disponibles
  final List<Map<String, String>> _languages = [
    {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷'},
    {'code': 'en', 'name': 'English', 'flag': '🇺🇸'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Section Devise
        _buildSectionTitle(AppStrings.selectCurrency),
        const SizedBox(height: AppSizes.paddingSm),
        _buildCurrencySelection(),

        const SizedBox(height: AppSizes.paddingLg),

        // Section Langue
        _buildSectionTitle(AppStrings.selectLanguage),
        const SizedBox(height: AppSizes.paddingSm),
        _buildLanguageSelection(),
      ],
    );
  }

  /// Construit le titre d'une section
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.titleMedium.copyWith(
        color: AppColors.textPrimary,
      ),
    ).animate().fadeIn(
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 600),
        );
  }

  /// Construit la sélection de devise
  Widget _buildCurrencySelection() {
    return Column(
      children: _currencies.map((currency) {
        final isSelected = currency['code'] == widget.selectedCurrency;
        return _buildSelectionTile(
          code: currency['code']!,
          name: currency['name']!,
          flag: currency['flag']!,
          isSelected: isSelected,
          onTap: () => widget.onCurrencyChanged(currency['code']!),
        );
      }).toList(),
    ).animate().fadeIn(
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 700),
        );
  }

  /// Construit la sélection de langue
  Widget _buildLanguageSelection() {
    return Column(
      children: _languages.map((language) {
        final isSelected = language['code'] == widget.selectedLanguage;
        return _buildSelectionTile(
          code: language['code']!,
          name: language['name']!,
          flag: language['flag']!,
          isSelected: isSelected,
          onTap: () => widget.onLanguageChanged(language['code']!),
        );
      }).toList(),
    ).animate().fadeIn(
          duration: const Duration(milliseconds: AppSizes.animationMedium),
          delay: const Duration(milliseconds: 800),
        );
  }

  /// Construit une tuile de sélection
  Widget _buildSelectionTile({
    required String code,
    required String name,
    required String flag,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.paddingXs),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: AppSizes.animationFast),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.paddingMd,
              vertical: AppSizes.paddingSm,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withOpacity(0.1)
                  : AppColors.surface,
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.grey300,
                width: isSelected ? 2 : 1,
              ),
              borderRadius: BorderRadius.circular(AppSizes.radiusMd),
            ),
            child: Row(
              children: [
                // Drapeau
                Text(
                  flag,
                  style: const TextStyle(fontSize: 24),
                ),

                const SizedBox(width: AppSizes.paddingMd),

                // Nom et code
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.textPrimary,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                      Text(
                        code,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: isSelected
                              ? AppColors.primary.withOpacity(0.7)
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                // Indicateur de sélection
                AnimatedContainer(
                  duration:
                      const Duration(milliseconds: AppSizes.animationFast),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.grey400,
                      width: 2,
                    ),
                  ),
                  child: isSelected
                      ? const Icon(
                          Icons.check,
                          size: 16,
                          color: AppColors.white,
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
