import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/components/index.dart';
import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/extensions/string_extensions.dart';
import 'package:daily_needs_mobile_app/src/core/utils/asset_url.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';
import 'package:daily_needs_mobile_app/src/core/widgets/index.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/home_section.dart';

/// Renders `CATEGORY_PRODUCTS` home sections (e.g. Ayurvedic Products,
/// Home & Living) matching React `TrendingCategoriesV2` mobile layout (`SH-01`).
class HomeCategoryProductsSection extends StatelessWidget {
  const HomeCategoryProductsSection({
    super.key,
    required this.section,
    required this.countryName,
    required this.formatPrice,
    required this.onSeeAllCategory,
    required this.onProductTap,
    required this.onAddToCart,
  });

  final HomeSectionData section;
  final String countryName;
  final String Function(num amount) formatPrice;
  final ValueChanged<HomeCategoryItem> onSeeAllCategory;
  final ValueChanged<HomeProductItem> onProductTap;
  final ValueChanged<HomeProductItem> onAddToCart;

  @override
  Widget build(BuildContext context) {
    final nonEmptyCategories =
        section.categories.where((c) => c.products.isNotEmpty).toList();
    if (nonEmptyCategories.isEmpty) {
      return const SizedBox.shrink();
    }

    final title = section.title.toTitleCase();
    final heading = countryName.isNotEmpty
        ? context.l10n.sectionTitleWithCountry(title, countryName)
        : title;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
        vertical: 10,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: DnTextStyle.h2.withColor(DnColors.textPrimary),
          ),
          if (section.subtitle != null &&
              section.subtitle!.trim().isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              section.subtitle!,
              style: DnTextStyle.body2.withColor(DnColors.textSecondary),
            ),
          ],
          const SizedBox(height: 12),
          for (var i = 0; i < nonEmptyCategories.length; i++) ...[
            _CategoryProductGroup(
              category: nonEmptyCategories[i],
              formatPrice: formatPrice,
              onSeeAll: () => onSeeAllCategory(nonEmptyCategories[i]),
              onProductTap: onProductTap,
              onAddToCart: onAddToCart,
            ),
            if (i < nonEmptyCategories.length - 1) const SizedBox(height: 18),
          ],
        ],
      ),
    );
  }
}

class _CategoryProductGroup extends StatelessWidget {
  const _CategoryProductGroup({
    required this.category,
    required this.formatPrice,
    required this.onSeeAll,
    required this.onProductTap,
    required this.onAddToCart,
  });

  final HomeCategoryItem category;
  final String Function(num amount) formatPrice;
  final VoidCallback onSeeAll;
  final ValueChanged<HomeProductItem> onProductTap;
  final ValueChanged<HomeProductItem> onAddToCart;

  @override
  Widget build(BuildContext context) {
    final visibleProducts = category.products.take(4).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                category.name.toTitleCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: DnTextStyle.h3.withColor(DnColors.textPrimary),
              ),
            ),
            DnTextButton(
              text: context.l10n.seeAll,
              underline: true,
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              textStyle: DnTextStyle.caption.semiBold,
              onPressed: onSeeAll,
            ),
          ],
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: visibleProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            mainAxisExtent: 288,
          ),
          itemBuilder: (context, index) {
            final product = visibleProducts[index];
            final comparePrice = product.effectiveComparePrice;
            return ProductCard(
              title: product.title,
              formattedPrice: formatPrice(product.effectivePrice),
              formattedCompareAtPrice:
                  comparePrice != null ? formatPrice(comparePrice) : null,
              imageUrl: resolveAssetUrl(product.thumbnail),
              inStock: product.inStock,
              onTap: () => onProductTap(product),
              onAddToCart: () => onAddToCart(product),
            );
          },
        ),
      ],
    );
  }
}
