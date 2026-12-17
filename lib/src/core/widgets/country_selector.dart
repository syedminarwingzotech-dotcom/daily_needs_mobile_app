import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/country_currency_option.dart';

/// Header bar showing `Deliver to: Country | CURRENCY` with tap action.
class CountrySelector extends StatelessWidget {
  const CountrySelector({
    super.key,
    required this.selected,
    required this.onTap,
  });

  final CountryCurrencyOption selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppConstants.minTapTarget),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          child: Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 18,
                color: DnColors.primary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  context.l10n.deliverToPrefix(selected.displayLabel),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DnTextStyle.subtitle2.withColor(DnColors.primary),
                ),
              ),
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: DnColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
