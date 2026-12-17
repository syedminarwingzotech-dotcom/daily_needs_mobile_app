import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/components/src/buttons/src/dn_button.dart';
import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';

/// Solid primary CTA button using Daily Needs `#166534` brand green.
class DnPrimaryButton extends DnButton {
  const DnPrimaryButton({
    super.key,
    required super.text,
    required super.onPressed,
    super.isEnabled = true,
    super.isLoading = false,
    super.width = double.infinity,
    super.height = AppConstants.primaryButtonHeight,
    super.textStyle,
    super.padding,
    super.margin,
    super.borderRadius = AppConstants.defaultRadius,
    super.elevation = AppConstants.defaultElevation,
    super.animationDuration,
    super.trailingIcon,
    super.prefixIcon,
    super.identifier,
    this.backgroundColor,
    this.disabledBgColor,
    this.textColor,
    this.disabledTxtColor,
  });

  final Color? backgroundColor;
  final Color? disabledBgColor;
  final Color? textColor;
  final Color? disabledTxtColor;

  @override
  TextStyle get enabledTextStyle => textStyle ?? DnTextStyle.subtitle1.semiBold;

  @override
  TextStyle get disabledTextStyle => textStyle ?? DnTextStyle.subtitle1;

  @override
  Color get enabledBackgroundColor => backgroundColor ?? DnColors.primary;

  @override
  Color get disabledBackgroundColor => disabledBgColor ?? DnColors.border;

  @override
  Color get enabledBorderColor => Colors.transparent;

  @override
  Color get disabledBorderColor => Colors.transparent;

  @override
  Color get enabledTextColor => textColor ?? DnColors.white;

  @override
  Color get disabledTextColor => disabledTxtColor ?? DnColors.textMuted;
}
