import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';

/// Compact `- qty +` selector with 48 px accessible tap targets.
class QuantitySelector extends StatelessWidget {
  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.onChanged,
    this.minQuantity = 1,
    this.maxQuantity = 99,
  });

  final int quantity;
  final ValueChanged<int> onChanged;
  final int minQuantity;
  final int maxQuantity;

  @override
  Widget build(BuildContext context) {
    final l10n = context.maybeL10n;

    return Container(
      height: AppConstants.minTapTarget,
      decoration: BoxDecoration(
        color: DnColors.white,
        borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
        border: Border.all(color: DnColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed:
                quantity > minQuantity ? () => onChanged(quantity - 1) : null,
            icon: const Icon(Icons.remove, size: 18),
            constraints: const BoxConstraints(
              minWidth: AppConstants.minTapTarget,
              minHeight: AppConstants.minTapTarget,
            ),
            tooltip: l10n?.decreaseQuantity ?? 'Decrease quantity',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text('$quantity', style: DnTextStyle.subtitle2.semiBold),
          ),
          IconButton(
            onPressed:
                quantity < maxQuantity ? () => onChanged(quantity + 1) : null,
            icon: const Icon(Icons.add, size: 18),
            constraints: const BoxConstraints(
              minWidth: AppConstants.minTapTarget,
              minHeight: AppConstants.minTapTarget,
            ),
            tooltip: l10n?.increaseQuantity ?? 'Increase quantity',
          ),
        ],
      ),
    );
  }
}
