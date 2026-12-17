import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/enums/index.dart';

/// Type-specific placeholder skeleton displayed while a Home section loads.
class HomeSectionSkeleton extends StatelessWidget {
  const HomeSectionSkeleton({
    super.key,
    required this.sectionType,
  });

  final HomeSectionType sectionType;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
        vertical: 10,
      ),
      child: switch (sectionType) {
        HomeSectionType.sliders || HomeSectionType.banners => _box(height: 176),
        HomeSectionType.categories => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _box(width: 160, height: 18, radius: 6),
              const SizedBox(height: 12),
              Row(
                children: [
                  for (var i = 0; i < 4; i++) ...[
                    Expanded(child: _box(height: 82)),
                    if (i < 3) const SizedBox(width: 10),
                  ],
                ],
              ),
            ],
          ),
        HomeSectionType.brands => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _box(width: 150, height: 18, radius: 6),
              const SizedBox(height: 12),
              Row(
                children: [
                  for (var i = 0; i < 3; i++) ...[
                    Expanded(child: _box(height: 52)),
                    if (i < 2) const SizedBox(width: 10),
                  ],
                ],
              ),
            ],
          ),
        HomeSectionType.categoryProducts || HomeSectionType.unknown => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _box(width: 180, height: 18, radius: 6),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _box(height: 210)),
                  const SizedBox(width: 12),
                  Expanded(child: _box(height: 210)),
                ],
              ),
            ],
          ),
      },
    );
  }

  Widget _box({
    double? width,
    required double height,
    double radius = AppConstants.cardRadius,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: DnColors.primarySoft.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
