import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';

/// Customizable text field matching `ScaTextField` conventions and the Daily
/// Needs wireframe design system.
class DnTextField extends StatefulWidget {
  const DnTextField({
    super.key,
    required this.label,
    this.identifier,
    this.hintText,
    this.keyboardType = TextInputType.text,
    this.isPassword = false,
    this.errorText,
    this.isLoading = false,
    this.controller,
    this.onChanged,
    this.onTap,
    this.onFocusGained,
    this.onFocusLost,
    this.validator,
    this.enabled = true,
    this.maxLength,
    this.showCounter = false,
    this.hasExternalError = false,
    this.prefixIcon,
    this.suffixIcon,
    this.customSuffixIcon,
    this.onSuffixIconPressed,
    this.bottomWidget,
    this.borderRadius,
    this.contentPadding,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.autofocus = false,
    this.textInputAction,
    this.onSubmitted,
    this.obscureText,
    this.textStyle,
    this.labelStyle,
    this.hintStyle,
    this.errorStyle,
    this.focusNode,
    this.enableInteractiveSelection = true,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.showErrorState = false,
    this.isValid,
    this.normalBorderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.disabledBorderColor,
    this.useFloatingLabel = false,
    this.autofillHints,
  });

  final String? identifier;
  final String label;
  final String? hintText;
  final TextInputType keyboardType;
  final bool isPassword;
  final String? errorText;
  final bool isLoading;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final VoidCallback? onFocusGained;
  final VoidCallback? onFocusLost;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final int? maxLength;
  final bool showCounter;
  final bool hasExternalError;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? customSuffixIcon;
  final VoidCallback? onSuffixIconPressed;
  final Widget? bottomWidget;
  final double? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final bool autocorrect;
  final bool enableSuggestions;
  final bool autofocus;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final bool? obscureText;
  final TextStyle? textStyle;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final TextStyle? errorStyle;
  final FocusNode? focusNode;
  final bool enableInteractiveSelection;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final bool showErrorState;
  final bool? isValid;
  final Color? normalBorderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final Color? disabledBorderColor;
  final bool useFloatingLabel;
  final Iterable<String>? autofillHints;

  String? get effectiveIdentifier {
    if (identifier != null) return identifier;
    final k = key;
    return k is ValueKey<String> ? k.value : null;
  }

  @override
  State<DnTextField> createState() => _DnTextFieldState();
}

class _DnTextFieldState extends State<DnTextField> {
  late bool _obscureText;
  late TextEditingController _controller;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText ?? widget.isPassword;
    _controller = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (mounted) {
      setState(() {});
    }
    if (_focusNode.hasFocus) {
      widget.onFocusGained?.call();
    } else {
      widget.onFocusLost?.call();
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  Widget? _buildSuffixIcon(BuildContext context) {
    if (widget.isLoading) {
      return const SizedBox(
        width: 20,
        height: 20,
        child: Padding(
          padding: EdgeInsets.all(12.0),
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    if (widget.showErrorState && widget.isValid != null) {
      return widget.isValid!
          ? const Icon(Icons.check_circle, color: DnColors.success)
          : const Icon(Icons.cancel, color: DnColors.error);
    }

    if (widget.customSuffixIcon != null) {
      if (widget.onSuffixIconPressed != null) {
        return IconButton(
          icon: widget.customSuffixIcon!,
          onPressed: widget.onSuffixIconPressed,
        );
      }
      return widget.customSuffixIcon!;
    }

    if (widget.isPassword) {
      final l10n = context.maybeL10n;
      return IconButton(
        icon: Icon(
          _obscureText
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          color: DnColors.textMuted,
        ),
        onPressed: _togglePasswordVisibility,
        tooltip: _obscureText
            ? (l10n?.showPassword ?? 'Show password')
            : (l10n?.hidePassword ?? 'Hide password'),
      );
    }

    return widget.suffixIcon;
  }

  Color _borderColor({required bool focused}) {
    if (!widget.enabled) {
      return widget.disabledBorderColor ?? DnColors.borderSubtle;
    }
    if ((widget.errorText != null && widget.errorText!.isNotEmpty) ||
        widget.hasExternalError) {
      return widget.errorBorderColor ?? DnColors.error;
    }
    if (focused) {
      return widget.focusedBorderColor ?? DnColors.primary;
    }
    return widget.normalBorderColor ?? DnColors.border;
  }

  @override
  Widget build(BuildContext context) {
    final radius = widget.borderRadius ?? AppConstants.defaultRadius;
    final hasError =
        (widget.errorText != null && widget.errorText!.isNotEmpty) ||
            widget.hasExternalError;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!widget.useFloatingLabel) ...[
          Text(
            widget.label,
            style: widget.labelStyle ??
                DnTextStyle.subtitle2.withColor(
                  hasError ? DnColors.error : DnColors.textPrimary,
                ),
          ),
          const SizedBox(height: 6),
        ],
        Semantics(
          identifier: widget.effectiveIdentifier,
          child: TextFormField(
            controller: _controller,
            focusNode: _focusNode,
            keyboardType: widget.keyboardType,
            obscureText: _obscureText,
            enabled: widget.enabled && !widget.isLoading,
            autofillHints: widget.autofillHints,
            onChanged: widget.onChanged,
            onTapOutside: (_) => FocusScope.of(context).unfocus(),
            onTap: widget.onTap,
            validator: widget.validator,
            maxLength: widget.maxLength,
            autocorrect: widget.isPassword ? false : widget.autocorrect,
            enableSuggestions:
                widget.isPassword ? false : widget.enableSuggestions,
            autofocus: widget.autofocus,
            textInputAction: widget.textInputAction,
            onFieldSubmitted: widget.onSubmitted,
            enableInteractiveSelection: widget.enableInteractiveSelection,
            textCapitalization: widget.textCapitalization,
            inputFormatters: widget.inputFormatters,
            style: widget.textStyle ??
                DnTextStyle.body1.withColor(
                  widget.enabled ? DnColors.textPrimary : DnColors.textMuted,
                ),
            decoration: InputDecoration(
              labelText: widget.useFloatingLabel ? widget.label : null,
              hintText: widget.hintText,
              hintStyle: widget.hintStyle,
              errorText: widget.errorText,
              errorStyle: widget.errorStyle,
              counterText: widget.showCounter ? null : '',
              prefixIcon: widget.prefixIcon,
              suffixIcon: _buildSuffixIcon(context),
              contentPadding: widget.contentPadding ??
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              filled: true,
              fillColor:
                  widget.enabled ? DnColors.white : DnColors.surfaceMuted,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: BorderSide(color: _borderColor(focused: false)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: BorderSide(
                  color: _borderColor(focused: true),
                  width: 1.5,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: BorderSide(
                  color: widget.errorBorderColor ?? DnColors.error,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: BorderSide(
                  color: widget.errorBorderColor ?? DnColors.error,
                  width: 1.5,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: BorderSide(
                  color: widget.disabledBorderColor ?? DnColors.borderSubtle,
                ),
              ),
            ),
          ),
        ),
        if (widget.bottomWidget != null) ...[
          const SizedBox(height: 6),
          widget.bottomWidget!,
        ],
      ],
    );
  }
}
