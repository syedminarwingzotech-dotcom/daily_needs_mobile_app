import 'package:flutter_test/flutter_test.dart';

import 'package:daily_needs_mobile_app/app.dart';
import 'package:daily_needs_mobile_app/flavors.dart';
import 'package:daily_needs_mobile_app/src/core/utils/flavor_config.dart';

void main() {
  testWidgets('App renders in dev flavor', (WidgetTester tester) async {
    F.appFlavor = Flavor.dev;
    FlavorConfig(
      flavor: Flavor.dev,
      appName: 'Daily Needs Dev',
      apiBaseUrl: 'http://10.0.2.2:3001/api',
      enableLogging: true,
    );

    await tester.pumpWidget(const App());

    expect(find.text('Daily Needs'), findsOneWidget);
    expect(find.textContaining('DEV •'), findsOneWidget);
    expect(FlavorConfig.isDev(), isTrue);
    expect(FlavorConfig.isProduction(), isFalse);
  });

  testWidgets('App renders in prod flavor without dev badge', (
    WidgetTester tester,
  ) async {
    F.appFlavor = Flavor.prod;
    FlavorConfig(
      flavor: Flavor.prod,
      appName: 'Daily Needs',
      apiBaseUrl: 'https://api.dailyneeds.example.com/api',
      enableLogging: false,
    );

    await tester.pumpWidget(const App());

    expect(find.text('Daily Needs'), findsOneWidget);
    expect(find.textContaining('DEV •'), findsNothing);
    expect(FlavorConfig.isProduction(), isTrue);
    expect(FlavorConfig.isDev(), isFalse);
  });
}
