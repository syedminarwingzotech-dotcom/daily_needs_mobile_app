import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/utils/asset_url.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/home_section.dart';

/// Renders `SLIDERS` (e.g. Section 43) and `BANNERS` (e.g. Section 46)
/// matching React `SliderWithOnePromo` / `HeroSectionV2Container` and `SH-01`.
class HomeSliderSection extends StatefulWidget {
  const HomeSliderSection({
    super.key,
    required this.section,
    required this.onNavigateLink,
  });

  final HomeSectionData section;
  final ValueChanged<String> onNavigateLink;

  @override
  State<HomeSliderSection> createState() => _HomeSliderSectionState();
}

class _HomeSliderSectionState extends State<HomeSliderSection> {
  final PageController _pageController = PageController();
  int _activePage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final heroItems = widget.section.allHeroItems;
    final promo = widget.section.primaryPromo;

    if (heroItems.isEmpty && promo == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
        vertical: 10,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (heroItems.isNotEmpty) ...[
            SizedBox(
              height: 176,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppConstants.bannerRadius),
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: heroItems.length,
                  onPageChanged: (index) => setState(() => _activePage = index),
                  itemBuilder: (context, index) => _BannerSlideCard(
                    item: heroItems[index],
                    onTap: () {
                      final link = heroItems[index].navigationLink;
                      if (link != null && link.trim().isNotEmpty) {
                        widget.onNavigateLink(link.trim());
                      }
                    },
                  ),
                ),
              ),
            ),
            if (heroItems.length > 1) ...[
              const SizedBox(height: 8),
              _CarouselDots(
                count: heroItems.length,
                activeIndex: _activePage,
              ),
            ],
          ],
          if (promo != null) ...[
            if (heroItems.isNotEmpty) const SizedBox(height: 10),
            _PromoCardTile(
              item: promo,
              onTap: () {
                final link = promo.navigationLink;
                if (link != null && link.trim().isNotEmpty) {
                  widget.onNavigateLink(link.trim());
                }
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _BannerSlideCard extends StatelessWidget {
  const _BannerSlideCard({
    required this.item,
    required this.onTap,
  });

  final HomeBannerItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final imageUrl = resolveAssetUrl(item.preferredImageUrl);

    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: DnColors.primarySoft,
          borderRadius: BorderRadius.circular(AppConstants.bannerRadius),
        ),
        child: imageUrl != null
            ? CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                placeholder: (_, _) => const _FallbackBannerContent(),
                errorWidget: (_, _, _) => const _FallbackBannerContent(),
              )
            : const _FallbackBannerContent(),
      ),
    );
  }
}

class _PromoCardTile extends StatelessWidget {
  const _PromoCardTile({
    required this.item,
    required this.onTap,
  });

  final HomeBannerItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final imageUrl = resolveAssetUrl(item.preferredImageUrl);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.cardRadius),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        child: SizedBox(
          height: 92,
          width: double.infinity,
          child: imageUrl != null
              ? CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => const _FallbackBannerContent(compact: true),
                  errorWidget: (_, _, _) =>
                      const _FallbackBannerContent(compact: true),
                )
              : const _FallbackBannerContent(compact: true),
        ),
      ),
    );
  }
}

class _FallbackBannerContent extends StatelessWidget {
  const _FallbackBannerContent({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      color: DnColors.primarySoft,
      padding: EdgeInsets.symmetric(
        horizontal: 18,
        vertical: compact ? 12 : 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            l10n.appTitle,
            style: (compact ? DnTextStyle.h3 : DnTextStyle.h1)
                .withColor(DnColors.primary),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.appTagline,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: DnTextStyle.body2.withColor(DnColors.primaryDark),
          ),
        ],
      ),
    );
  }
}

class _CarouselDots extends StatelessWidget {
  const _CarouselDots({
    required this.count,
    required this.activeIndex,
  });

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == activeIndex;
        return AnimatedContainer(
          duration: AppConstants.shortAnimation,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: isActive ? 18 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: isActive ? DnColors.primary : DnColors.border,
            borderRadius: BorderRadius.circular(AppConstants.pillRadius),
          ),
        );
      }),
    );
  }
}
