import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/extensions/string_extensions.dart';

/// Brand chip/card used in Home `Top brands` and Brands listing (SH-15).
class BrandCard extends StatelessWidget {
  const BrandCard({
    super.key,
    required this.name,
    this.logoUrl,
    this.onTap,
  });

  final String name;
  final String? logoUrl;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: DnColors.white,
      borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
        child: Container(
          constraints:
              const BoxConstraints(minHeight: AppConstants.minTapTarget),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
            border: Border.all(color: DnColors.borderSubtle),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (logoUrl != null && logoUrl!.isNotEmpty) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: CachedNetworkImage(
                    imageUrl: logoUrl!,
                    width: 24,
                    height: 24,
                    fit: BoxFit.contain,
                    errorWidget: (_, _, _) => const SizedBox.shrink(),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Text(name.toTitleCase(), style: DnTextStyle.subtitle2.semiBold),
            ],
          ),
        ),
      ),
    );
  }
}
