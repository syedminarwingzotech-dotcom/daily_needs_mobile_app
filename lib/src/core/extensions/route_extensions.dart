import 'package:go_router/go_router.dart';

import 'package:daily_needs_mobile_app/src/core/constants/dn_routes.dart';

/// Route helper extension on [GoRouterState] matching `sca-mobile-app`.
extension RouteExtensions on GoRouterState {
  String get currentRouteName {
    if (name != null && name!.isNotEmpty) {
      return name!;
    }

    final segments = matchedLocation.split('/');
    if (segments.length < 2 || segments[1].isEmpty) {
      return DnRoutes.home.name;
    }
    return segments[1];
  }
}
