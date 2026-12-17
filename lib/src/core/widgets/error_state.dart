import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/components/index.dart';
import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';

/// Standard recoverable error state with retry callback.
class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    required this.message,
    this.title,
    this.onRetry,
  });

  final String? title;
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding * 1.5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 48,
              color: DnColors.error,
            ),
            const SizedBox(height: 12),
            Text(
              title ?? l10n.somethingWentWrong,
              textAlign: TextAlign.center,
              style: DnTextStyle.h3.withColor(DnColors.textPrimary),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: DnTextStyle.body2.withColor(DnColors.textSecondary),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 20),
              DnPrimaryButton(
                text: l10n.retry,
                width: 180,
                onPressed: onRetry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
