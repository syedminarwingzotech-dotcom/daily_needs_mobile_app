import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/components/index.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/extensions/string_extensions.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';
import 'package:daily_needs_mobile_app/src/core/widgets/price_widget.dart';

/// Product card used in Home Best Sellers, Product Listing, Search Results,
/// Wishlist, and Buy Again grids.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.title,
    required this.formattedPrice,
    this.formattedCompareAtPrice,
    this.imageUrl,
    this.inStock = true,
    this.onTap,
    this.onAddToCart,
  });

  final String title;
  final String formattedPrice;
  final String? formattedCompareAtPrice;
  final String? imageUrl;
  final bool inStock;
  final VoidCallback? onTap;
  final VoidCallback? onAddToCart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return DnCard(
      padding: const EdgeInsets.all(10),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: DnColors.primarySoft,
                borderRadius: BorderRadius.circular(8),
              ),
              clipBehavior: Clip.antiAlias,
              child: imageUrl != null && imageUrl!.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: imageUrl!,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => const Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                      errorWidget: (_, _, _) => const Icon(
                        Icons.local_grocery_store_outlined,
                        color: DnColors.primary,
                        size: 32,
                      ),
                    )
                  : const Icon(
                      Icons.local_grocery_store_outlined,
                      color: DnColors.primary,
                      size: 32,
                    ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title.toTitleCase(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: DnTextStyle.body2.medium.copyWith(height: 1.25),
          ),
          const SizedBox(height: 6),
          PriceWidget(
            formattedPrice: formattedPrice,
            formattedCompareAtPrice: formattedCompareAtPrice,
          ),
          const SizedBox(height: 8),
          DnPrimaryButton(
            text: inStock ? l10n.addToCart : l10n.outOfStock,
            isEnabled: inStock,
            height: 40,
            borderRadius: 8,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            textStyle: DnTextStyle.caption.semiBold.copyWith(fontSize: 13),
            onPressed: onAddToCart,
          ),
        ],
      ),
    );
  }
}
