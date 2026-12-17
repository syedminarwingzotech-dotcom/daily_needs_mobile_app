import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:daily_needs_mobile_app/src/core/constants/dn_routes.dart';
import 'package:daily_needs_mobile_app/src/core/extensions/route_extensions.dart';
import 'package:daily_needs_mobile_app/src/core/navigation/root_navigator_key.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';
import 'package:daily_needs_mobile_app/src/core/widgets/src/app_shell.dart';
import 'package:daily_needs_mobile_app/src/features/authentication/screens/welcome/welcome_screen.dart';
import 'package:daily_needs_mobile_app/src/features/home/screens/home/home_screen.dart';
import 'package:daily_needs_mobile_app/src/features/splash/screens/splash_screen.dart';

/// Builds the application's [GoRouter] using [DnRoutes] and [AppShell]
/// (matching `sca-mobile-app/lib/src/core/routes/routes.dart`).
GoRouter createAppRouter({
  String? initialLocation,
  GlobalKey<NavigatorState>? navigatorKey,
}) {
  return GoRouter(
    navigatorKey: navigatorKey ?? rootNavigatorKey,
    initialLocation: initialLocation ?? DnRoutes.splash.path,
    routes: [
      GoRoute(
        name: DnRoutes.splash.name,
        path: DnRoutes.splash.path,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        name: DnRoutes.welcome.name,
        path: DnRoutes.welcome.path,
        builder: (context, state) => const WelcomeScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(
            navigationShell: navigationShell,
            currentRoute: state.currentRouteName,
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: DnRoutes.home.name,
                path: DnRoutes.home.path,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: DnRoutes.categories.name,
                path: DnRoutes.categories.path,
                builder: (context, state) => TabPlaceholderScreen(
                  titleBuilder: (ctx) => ctx.l10n.tabCategories,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: DnRoutes.search.name,
                path: DnRoutes.search.path,
                builder: (context, state) => TabPlaceholderScreen(
                  titleBuilder: (ctx) => ctx.l10n.tabSearch,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: DnRoutes.cart.name,
                path: DnRoutes.cart.path,
                builder: (context, state) => TabPlaceholderScreen(
                  titleBuilder: (ctx) => ctx.l10n.cartTitle,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: DnRoutes.account.name,
                path: DnRoutes.account.path,
                builder: (context, state) => TabPlaceholderScreen(
                  titleBuilder: (ctx) => ctx.l10n.accountTitle,
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
