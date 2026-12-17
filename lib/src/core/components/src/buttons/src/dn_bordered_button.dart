import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/components/src/buttons/src/dn_button.dart';
import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';

/// Outlined secondary button with transparent background and `#166534` border.
class DnBorderedButton extends DnButton {
  const DnBorderedButton({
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
    this.borderColor,
    this.disabledBorderClr,
    this.textColor,
    this.disabledTxtColor,
  });

  final Color? borderColor;
  final Color? disabledBorderClr;
  final Color? textColor;
  final Color? disabledTxtColor;

  @override
  TextStyle get enabledTextStyle => textStyle ?? DnTextStyle.subtitle1.semiBold;

  @override
  TextStyle get disabledTextStyle => textStyle ?? DnTextStyle.subtitle1;

  @override
  Color get enabledBackgroundColor => Colors.transparent;

  @override
  Color get disabledBackgroundColor => Colors.transparent;

  @override
  Color get enabledBorderColor => borderColor ?? DnColors.primary;

  @override
  Color get disabledBorderColor => disabledBorderClr ?? DnColors.border;

  @override
  Color get enabledTextColor => textColor ?? DnColors.primary;

  @override
  Color get disabledTextColor => disabledTxtColor ?? DnColors.textMuted;
}
