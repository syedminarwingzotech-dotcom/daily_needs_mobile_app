import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/components/src/buttons/src/dn_button.dart';
import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';

/// Transparent text button with 48 px minimum tap target.
class DnTextButton extends DnButton {
  const DnTextButton({
    super.key,
    required super.text,
    required super.onPressed,
    super.isEnabled = true,
    super.isLoading = false,
    super.width,
    super.height = AppConstants.minTapTarget,
    super.textStyle,
    super.padding,
    super.margin,
    super.borderRadius = 8.0,
    super.elevation = AppConstants.defaultElevation,
    super.animationDuration,
    super.trailingIcon,
    super.prefixIcon,
    super.identifier,
    this.textColor,
    this.disabledTxtColor,
    this.underline = false,
    this.underlineColor,
  });

  final Color? textColor;
  final Color? disabledTxtColor;
  final bool underline;
  final Color? underlineColor;

  @override
  TextStyle get enabledTextStyle =>
      textStyle ??
      DnTextStyle.subtitle1.semiBold.copyWith(
        decoration: underline ? TextDecoration.underline : TextDecoration.none,
        decorationColor: underline ? (underlineColor ?? enabledTextColor) : null,
      );

  @override
  TextStyle get disabledTextStyle =>
      textStyle ??
      DnTextStyle.subtitle1.copyWith(
        decoration: underline ? TextDecoration.underline : TextDecoration.none,
        decorationColor:
            underline ? (underlineColor ?? disabledTextColor) : null,
      );

  @override
  Color get enabledBackgroundColor => Colors.transparent;

  @override
  Color get disabledBackgroundColor => Colors.transparent;

  @override
  Color get enabledBorderColor => Colors.transparent;

  @override
  Color get disabledBorderColor => Colors.transparent;

  @override
  Color get enabledTextColor => textColor ?? DnColors.primary;

  @override
  Color get disabledTextColor => disabledTxtColor ?? DnColors.textMuted;
}
