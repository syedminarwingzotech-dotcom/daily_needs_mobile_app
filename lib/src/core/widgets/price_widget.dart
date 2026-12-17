import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';

/// Displays formatted product or order pricing with optional compare-at price.
class PriceWidget extends StatelessWidget {
  const PriceWidget({
    super.key,
    required this.formattedPrice,
    this.formattedCompareAtPrice,
    this.fontSize = 15,
  });

  final String formattedPrice;
  final String? formattedCompareAtPrice;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 6,
      children: [
        Text(
          formattedPrice,
          style: DnTextStyle.subtitle1.bold.copyWith(
            fontSize: fontSize,
            color: DnColors.textPrimary,
          ),
        ),
        if (formattedCompareAtPrice != null &&
            formattedCompareAtPrice!.isNotEmpty)
          Text(
            formattedCompareAtPrice!,
            style: DnTextStyle.caption.copyWith(
              decoration: TextDecoration.lineThrough,
              color: DnColors.textMuted,
            ),
          ),
      ],
    );
  }
}
