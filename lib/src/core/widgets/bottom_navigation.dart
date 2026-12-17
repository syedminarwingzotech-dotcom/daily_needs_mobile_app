import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';

/// 5-tab wireframe bottom navigation (`Home`, `Categories`, `Search`, `Cart`, `Account`).
class BottomNavigation extends StatelessWidget {
  const BottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.cartItemCount = 0,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final int cartItemCount;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      backgroundColor: DnColors.white,
      indicatorColor: DnColors.primarySoft,
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.home_outlined),
          selectedIcon: const Icon(Icons.home_rounded, color: DnColors.primary),
          label: l10n.tabHome,
        ),
        NavigationDestination(
          icon: const Icon(Icons.grid_view_outlined),
          selectedIcon:
              const Icon(Icons.grid_view_rounded, color: DnColors.primary),
          label: l10n.tabCategories,
        ),
        NavigationDestination(
          icon: const Icon(Icons.search_outlined),
          selectedIcon:
              const Icon(Icons.search_rounded, color: DnColors.primary),
          label: l10n.tabSearch,
        ),
        NavigationDestination(
          icon: Badge(
            isLabelVisible: cartItemCount > 0,
            label: Text('$cartItemCount'),
            backgroundColor: DnColors.primary,
            child: const Icon(Icons.shopping_cart_outlined),
          ),
          selectedIcon: Badge(
            isLabelVisible: cartItemCount > 0,
            label: Text('$cartItemCount'),
            backgroundColor: DnColors.primary,
            child: const Icon(
              Icons.shopping_cart_rounded,
              color: DnColors.primary,
            ),
          ),
          label: l10n.tabCart,
        ),
        NavigationDestination(
          icon: const Icon(Icons.person_outline_rounded),
          selectedIcon:
              const Icon(Icons.person_rounded, color: DnColors.primary),
          label: l10n.tabAccount,
        ),
      ],
    );
  }
}
