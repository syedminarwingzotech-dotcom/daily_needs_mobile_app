import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';

/// Consistent Daily Needs app bar following `CrcAppBar` conventions.
class DnAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DnAppBar({
    super.key,
    required this.title,
    this.actions,
    this.automaticallyImplyLeading = true,
  });

  final String title;
  final List<Widget>? actions;
  final bool automaticallyImplyLeading;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: DnTextStyle.h2.withColor(DnColors.textPrimary),
      ),
      automaticallyImplyLeading: automaticallyImplyLeading,
      backgroundColor: DnColors.white,
      foregroundColor: DnColors.textPrimary,
      actions: actions,
    );
  }
}
