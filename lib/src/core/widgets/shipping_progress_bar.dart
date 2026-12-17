import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';

/// Displays free-shipping threshold progress in cart (SH-05).
class ShippingProgressBar extends StatelessWidget {
  const ShippingProgressBar({
    super.key,
    required this.currentSubtotal,
    required this.freeShippingThreshold,
    required this.formatAmount,
  });

  final double currentSubtotal;
  final double freeShippingThreshold;
  final String Function(num amount) formatAmount;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final safeThreshold =
        freeShippingThreshold <= 0 ? 1.0 : freeShippingThreshold;
    final progress = (currentSubtotal / safeThreshold).clamp(0.0, 1.0);
    final remaining =
        (freeShippingThreshold - currentSubtotal).clamp(0.0, double.infinity);

    final message = remaining <= 0
        ? l10n.freeShippingUnlocked
        : l10n.freeShippingRemaining(formatAmount(remaining));

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: DnColors.primarySoft,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message,
            style: DnTextStyle.subtitle2.semiBold.withColor(DnColors.primary),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.pillRadius),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: DnColors.white,
              valueColor: const AlwaysStoppedAnimation<Color>(DnColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
