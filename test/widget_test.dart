import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:daily_needs_mobile_app/app.dart';
import 'package:daily_needs_mobile_app/flavors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_routes.dart';
import 'package:daily_needs_mobile_app/src/core/services/http_client.dart';
import 'package:daily_needs_mobile_app/src/core/services/token_storage.dart';
import 'package:daily_needs_mobile_app/src/core/utils/flavor_config.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/user_profile.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/home_repository.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/mocks/mock_home_repository.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/mocks/mock_startup_repository.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/startup_repository.dart';

Widget _buildTestApp({
  required Flavor flavor,
  required IStartupRepository repo,
  String? initialLocation,
}) {
  F.appFlavor = flavor;
  FlavorConfig(
    flavor: flavor,
    appName: flavor == Flavor.dev ? 'Daily Needs Dev' : 'Daily Needs',
    apiBaseUrl: flavor == Flavor.dev
        ? 'http://192.168.1.8:3001/api'
        : 'https://dailyneedsworld.com/api',
    enableLogging: false,
  );
  final tokenStorage = InMemoryTokenStorage();
  final httpClient = HttpClient(tokenStorage: tokenStorage, enableLogging: false);

  return MultiProvider(
    providers: [
      Provider<ITokenStorage>.value(value: tokenStorage),
      Provider<HttpClient>.value(value: httpClient),
      Provider<IStartupRepository>.value(value: repo),
      Provider<IHomeRepository>.value(value: MockHomeRepository()),
    ],
    child: App(
      initialLocation: initialLocation ?? DnRoutes.splash.path,
      textThemeOverride: ThemeData.light().textTheme,
    ),
  );
}

void main() {
  testWidgets('Splash loads config and navigates guest to Welcome on Continue', (
    WidgetTester tester,
  ) async {
    final repo = MockStartupRepository(healthy: true, welcomeSeen: false);
    await tester.pumpWidget(_buildTestApp(flavor: Flavor.dev, repo: repo));
    await tester.pumpAndSettle();

    expect(find.text('Daily Needs'), findsNWidgets(2));
    expect(find.text('Indian favourites, delivered worldwide'), findsOneWidget);
    expect(find.text('DEV'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Daily Needs'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);
  });

  testWidgets('Splash restores authenticated session and navigates to AppShell', (
    WidgetTester tester,
  ) async {
    final repo = MockStartupRepository(
      healthy: true,
      session: const RestoredSession(
        accessToken: 'jwt-token',
        user: UserProfile(
          id: 1,
          firstName: 'Asha',
          lastName: 'Patel',
          email: 'asha@example.com',
        ),
      ),
    );
    await tester.pumpWidget(_buildTestApp(flavor: Flavor.prod, repo: repo));
    await tester.pumpAndSettle();

    expect(find.text('DEV'), findsNothing);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Deliver to: United States | USD'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('Account'), findsOneWidget);
  });

  testWidgets('Splash shows non-blocking retry banner when server is unreachable', (
    WidgetTester tester,
  ) async {
    final repo = MockStartupRepository(healthy: false);
    await tester.pumpWidget(_buildTestApp(flavor: Flavor.dev, repo: repo));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Server unreachable'),
      findsOneWidget,
    );
    expect(find.text('Retry'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });
}
