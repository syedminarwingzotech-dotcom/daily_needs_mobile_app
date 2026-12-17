import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/extensions/string_extensions.dart';
import 'package:daily_needs_mobile_app/src/core/utils/asset_url.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';
import 'package:daily_needs_mobile_app/src/core/widgets/index.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/home_section.dart';

/// Renders `CATEGORIES` home sections (e.g. Beauty Products, Grocery,
/// Traditional Sweets) matching React `CategorySlider` and wireframe `SH-01`.
class HomeCategoriesSection extends StatelessWidget {
  const HomeCategoriesSection({
    super.key,
    required this.section,
    required this.countryName,
    required this.onCategoryTap,
  });

  final HomeSectionData section;
  final String countryName;
  final ValueChanged<HomeCategoryItem> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    if (section.categories.isEmpty) {
      return const SizedBox.shrink();
    }

    final title = section.title.toTitleCase();
    final heading = countryName.isNotEmpty
        ? context.l10n.sectionTitleWithCountry(title, countryName)
        : title;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.defaultPadding,
            ),
            child: Text(
              heading,
              style: DnTextStyle.h2.withColor(DnColors.textPrimary),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 112,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.defaultPadding,
              ),
              itemCount: section.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final category = section.categories[index];
                return CategoryCard(
                  name: category.name.toTitleCase(),
                  imageUrl: resolveAssetUrl(category.imageUrl),
                  onTap: () => onCategoryTap(category),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
