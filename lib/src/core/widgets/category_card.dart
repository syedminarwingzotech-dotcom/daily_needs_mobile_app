import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/extensions/string_extensions.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';

/// Compact category tile used on Home (`Shop by category`) and category carousels.
class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.name,
    this.imageUrl,
    this.productCount,
    this.onTap,
  });

  final String name;
  final String? imageUrl;
  final int? productCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.cardRadius),
      child: SizedBox(
        width: 82,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                color: DnColors.primarySoft,
                borderRadius: BorderRadius.circular(AppConstants.cardRadius),
              ),
              clipBehavior: Clip.antiAlias,
              child: imageUrl != null && imageUrl!.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: imageUrl!,
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) => const Icon(
                        Icons.category_outlined,
                        color: DnColors.primary,
                      ),
                    )
                  : const Icon(
                      Icons.category_outlined,
                      color: DnColors.primary,
                    ),
            ),
            const SizedBox(height: 6),
            Text(
              name.toTitleCase(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: DnTextStyle.caption.medium.withColor(DnColors.textPrimary),
            ),
            if (productCount != null)
              Text(
                context.l10n.itemCount(productCount!),
                style: DnTextStyle.overLine.withColor(DnColors.textMuted),
              ),
          ],
        ),
      ),
    );
  }
}
