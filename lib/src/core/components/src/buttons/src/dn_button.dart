import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';

/// Base button class providing consistent loading, disabled, icon, and
/// accessibility semantics across all Daily Needs button variants.
abstract class DnButton extends StatelessWidget {
  const DnButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isEnabled = true,
    this.isLoading = false,
    this.width,
    this.height = AppConstants.primaryButtonHeight,
    this.textStyle,
    this.padding,
    this.margin,
    this.borderRadius = AppConstants.defaultRadius,
    this.elevation = AppConstants.defaultElevation,
    this.animationDuration = AppConstants.shortAnimation,
    this.trailingIcon,
    this.prefixIcon,
    this.identifier,
  });

  final String text;
  final String? identifier;
  final VoidCallback? onPressed;
  final bool isEnabled;
  final bool isLoading;
  final double? width;
  final double height;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final double elevation;
  final Duration animationDuration;
  final Widget? trailingIcon;
  final Widget? prefixIcon;

  TextStyle get enabledTextStyle;
  TextStyle get disabledTextStyle;
  Color get enabledBackgroundColor;
  Color get disabledBackgroundColor;
  Color get enabledBorderColor;
  Color get disabledBorderColor;
  Color get enabledTextColor;
  Color get disabledTextColor;

  TextStyle get currentTextStyle =>
      isEnabled ? enabledTextStyle : disabledTextStyle;

  Color get currentBackgroundColor =>
      isEnabled ? enabledBackgroundColor : disabledBackgroundColor;

  Color get currentBorderColor =>
      isEnabled ? enabledBorderColor : disabledBorderColor;

  Color get currentTextColor =>
      isEnabled ? enabledTextColor : disabledTextColor;

  EdgeInsetsGeometry get currentPadding =>
      padding ?? const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: animationDuration,
      width: width,
      height: height,
      margin: margin,
      child: Material(
        color: Colors.transparent,
        child: Semantics(
          identifier: identifier,
          button: true,
          child: InkWell(
            onTap: isEnabled && !isLoading ? onPressed : null,
            borderRadius: BorderRadius.circular(borderRadius),
            child: Container(
              padding: currentPadding,
              decoration: BoxDecoration(
                color: currentBackgroundColor,
                borderRadius: BorderRadius.circular(borderRadius),
                border: Border.all(color: currentBorderColor, width: 1.0),
                boxShadow: elevation > 0
                    ? [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: elevation,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: isLoading
                  ? Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            currentTextColor,
                          ),
                        ),
                      ),
                    )
                  : Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (prefixIcon != null) ...[
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: prefixIcon!,
                            ),
                            const SizedBox(width: 8),
                          ],
                          Flexible(
                            child: Text(
                              text,
                              style: currentTextStyle.copyWith(
                                color: currentTextColor,
                              ),
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              softWrap: false,
                              maxLines: 1,
                            ),
                          ),
                          if (trailingIcon != null) ...[
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: trailingIcon!,
                            ),
                          ],
                        ],
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
