import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/components/index.dart';
import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';

/// Order summary card used in My Account (MA-01) and Order History (MA-04).
class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.orderNumber,
    required this.statusLabel,
    required this.summaryLine,
    required this.actionLabel,
    this.onTap,
  });

  final String orderNumber;
  final String statusLabel;
  final String summaryLine;
  final String actionLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return DnCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(orderNumber, style: DnTextStyle.subtitle1.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: DnColors.primarySoft,
                  borderRadius:
                      BorderRadius.circular(AppConstants.pillRadius),
                ),
                child: Text(
                  statusLabel,
                  style: DnTextStyle.overLine.withColor(DnColors.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            summaryLine,
            style: DnTextStyle.body2.withColor(DnColors.textSecondary),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                actionLabel,
                style: DnTextStyle.subtitle2.semiBold.withColor(DnColors.primary),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: DnColors.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
