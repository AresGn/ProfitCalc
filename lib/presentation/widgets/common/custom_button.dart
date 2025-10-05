import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/text_styles.dart';

/// Types de boutons disponibles
enum CustomButtonType {
  primary,
  secondary,
  outline,
  text,
}

/// Tailles de boutons disponibles
enum CustomButtonSize {
  small,
  medium,
  large,
}

/// Widget bouton personnalisé réutilisable
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final CustomButtonType type;
  final CustomButtonSize size;
  final IconData? icon;
  final bool isLoading;
  final bool isFullWidth;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = CustomButtonType.primary,
    this.size = CustomButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = false,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
  });

  /// Constructeur pour bouton primaire
  const CustomButton.primary({
    super.key,
    required this.text,
    this.onPressed,
    this.size = CustomButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = false,
    this.borderRadius,
  })  : type = CustomButtonType.primary,
        backgroundColor = null,
        textColor = null;

  /// Constructeur pour bouton secondaire
  const CustomButton.secondary({
    super.key,
    required this.text,
    this.onPressed,
    this.size = CustomButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = false,
    this.borderRadius,
  })  : type = CustomButtonType.secondary,
        backgroundColor = null,
        textColor = null;

  /// Constructeur pour bouton outline
  const CustomButton.outline({
    super.key,
    required this.text,
    this.onPressed,
    this.size = CustomButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = false,
    this.borderRadius,
  })  : type = CustomButtonType.outline,
        backgroundColor = null,
        textColor = null;

  /// Constructeur pour bouton texte
  const CustomButton.text({
    super.key,
    required this.text,
    this.onPressed,
    this.size = CustomButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = false,
    this.borderRadius,
  })  : type = CustomButtonType.text,
        backgroundColor = null,
        textColor = null;

  @override
  Widget build(BuildContext context) {
    final buttonHeight = _getButtonHeight();
    final buttonPadding = _getButtonPadding();
    final textStyle = _getTextStyle();
    final iconSize = _getIconSize();

    Widget buttonChild = _buildButtonContent(textStyle, iconSize);

    if (isFullWidth) {
      buttonChild = SizedBox(
        width: double.infinity,
        height: buttonHeight,
        child: buttonChild,
      );
    }

    switch (type) {
      case CustomButtonType.primary:
        return ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.primary,
            foregroundColor: textColor ?? AppColors.textOnPrimary,
            elevation: AppSizes.elevationLow,
            minimumSize: Size(AppSizes.buttonMinWidth, buttonHeight),
            padding: buttonPadding,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? AppSizes.radiusMd,
              ),
            ),
            textStyle: textStyle,
          ),
          child: buttonChild,
        );

      case CustomButtonType.secondary:
        return ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.grey100,
            foregroundColor: textColor ?? AppColors.textPrimary,
            elevation: AppSizes.elevationLow,
            minimumSize: Size(AppSizes.buttonMinWidth, buttonHeight),
            padding: buttonPadding,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? AppSizes.radiusMd,
              ),
            ),
            textStyle: textStyle,
          ),
          child: buttonChild,
        );

      case CustomButtonType.outline:
        return OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor ?? AppColors.primary,
            side: BorderSide(
              color: backgroundColor ?? AppColors.primary,
            ),
            minimumSize: Size(AppSizes.buttonMinWidth, buttonHeight),
            padding: buttonPadding,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? AppSizes.radiusMd,
              ),
            ),
            textStyle: textStyle,
          ),
          child: buttonChild,
        );

      case CustomButtonType.text:
        return TextButton(
          onPressed: isLoading ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: textColor ?? AppColors.primary,
            minimumSize: Size(AppSizes.buttonMinWidth, buttonHeight),
            padding: buttonPadding,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? AppSizes.radiusMd,
              ),
            ),
            textStyle: textStyle,
          ),
          child: buttonChild,
        );
    }
  }

  /// Construit le contenu du bouton
  Widget _buildButtonContent(TextStyle textStyle, double iconSize) {
    if (isLoading) {
      return SizedBox(
        width: iconSize,
        height: iconSize,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            textColor ??
                (type == CustomButtonType.primary
                    ? AppColors.textOnPrimary
                    : AppColors.primary),
          ),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: iconSize),
          const SizedBox(width: AppSizes.paddingSm),
          Flexible(
            child: Text(
              text,
              style: textStyle,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      );
    }

    return Text(text, style: textStyle);
  }

  /// Obtient la hauteur du bouton selon la taille
  double _getButtonHeight() {
    switch (size) {
      case CustomButtonSize.small:
        return AppSizes.buttonHeightSmall;
      case CustomButtonSize.medium:
        return AppSizes.buttonHeight;
      case CustomButtonSize.large:
        return AppSizes.buttonHeightLarge;
    }
  }

  /// Obtient le padding du bouton selon la taille
  EdgeInsets _getButtonPadding() {
    switch (size) {
      case CustomButtonSize.small:
        return const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingMd,
          vertical: AppSizes.paddingSm,
        );
      case CustomButtonSize.medium:
        return const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingLg,
          vertical: AppSizes.paddingMd,
        );
      case CustomButtonSize.large:
        return const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingXl,
          vertical: AppSizes.paddingLg,
        );
    }
  }

  /// Obtient le style de texte selon la taille
  TextStyle _getTextStyle() {
    switch (size) {
      case CustomButtonSize.small:
        return AppTextStyles.labelMedium;
      case CustomButtonSize.medium:
        return AppTextStyles.button;
      case CustomButtonSize.large:
        return AppTextStyles.button.copyWith(fontSize: 16);
    }
  }

  /// Obtient la taille de l'icône selon la taille du bouton
  double _getIconSize() {
    switch (size) {
      case CustomButtonSize.small:
        return AppSizes.iconSm;
      case CustomButtonSize.medium:
        return AppSizes.iconMd;
      case CustomButtonSize.large:
        return AppSizes.iconLg;
    }
  }
}
