import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';

import 'package:daily_needs_mobile_app/app.dart';
import 'package:daily_needs_mobile_app/flavors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_routes.dart';
import 'package:daily_needs_mobile_app/src/core/enums/index.dart';
import 'package:daily_needs_mobile_app/src/core/extensions/string_extensions.dart';
import 'package:daily_needs_mobile_app/src/core/services/http_client.dart';
import 'package:daily_needs_mobile_app/src/core/services/token_storage.dart';
import 'package:daily_needs_mobile_app/src/core/utils/asset_url.dart';
import 'package:daily_needs_mobile_app/src/core/utils/flavor_config.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/home_section.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/result.dart';
import 'package:daily_needs_mobile_app/src/domain/providers/data_providers/home_provider.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/home_repository.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/mocks/mock_home_repository.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/mocks/mock_startup_repository.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/startup_repository.dart';

void main() {
  setUp(() {
    F.appFlavor = Flavor.dev;
    FlavorConfig(
      flavor: Flavor.dev,
      appName: 'Daily Needs Dev',
      apiBaseUrl: 'http://192.168.1.8:3001/api',
      siteBaseUrl: 'http://localhost:3000',
      enableLogging: false,
    );
  });

  test('toTitleCase capitalizes headings, products, and all-caps names', () {
    expect('ayurvedic kashayam'.toTitleCase(), 'Ayurvedic Kashayam');
    expect('shop by category'.toTitleCase(), 'Shop By Category');
    expect('AYURVEDIC PRODUCTS'.toTitleCase(), 'Ayurvedic Products');
    expect('Home & Living'.toTitleCase(), 'Home & Living');
    expect('sunscreen SPF 50'.toTitleCase(), 'Sunscreen SPF 50');
  });

  test('resolveAssetUrl normalizes stale LAN uploads and preserves CDNs', () {
    expect(
      resolveAssetUrl(
        'http://192.168.1.1:3000/uploads/home-sliders//undefined-1795765474406-final.webp ',
      ),
      'http://192.168.1.8:3001/uploads/home-sliders/undefined-1795765474406-final.webp',
    );
    expect(
      resolveAssetUrl('http://192.168.1.1:3000/uploads/brand/374/null'),
      isNull,
    );
    expect(
      resolveAssetUrl(
        'https://cdn.shopify.com/s/files/1/0855/7143/6841/files/Kashayam.jpg?v=1',
      ),
      'https://cdn.shopify.com/s/files/1/0855/7143/6841/files/Kashayam.jpg?v=1',
    );
  });

  test('HomeRepository parses minimal layout and Section 43 & 45 payloads', () async {
    final mockClient = MockClient((request) async {
      if (request.url.path.endsWith('/home-page/minimal')) {
        return http.Response(
          jsonEncode({
            'status': 'SUCCESS',
            'message': 'OK',
            'data': {
              'sections': [
                {
                  'id': 43,
                  'storeId': 4,
                  'sectionType': 'SLIDERS',
                  'title': 'Home Sliders',
                  'displayOrder': 1,
                },
                {
                  'id': 45,
                  'storeId': 4,
                  'sectionType': 'CATEGORY_PRODUCTS',
                  'title': 'ayurvedic products',
                  'displayOrder': 0,
                },
              ],
            },
          }),
          200,
        );
      }

      if (request.url.path.endsWith('/home-page/sections/43')) {
        return http.Response(
          jsonEncode({
            'status': 'SUCCESS',
            'message': 'OK',
            'data': {
              'id': 43,
              'sectionType': 'SLIDERS',
              'title': 'Home Sliders',
              'sliders': [
                {
                  'id': 11,
                  'navigationLink': '/collections/condiments',
                  'imageUrl':
                      'http://192.168.1.1:3000/uploads/home-sliders//desktop.webp',
                  'mobileUrl':
                      'http://192.168.1.1:3000/uploads/home-sliders//mobile.webp',
                },
              ],
              'promoCard': {
                'id': 12,
                'navigationLink': '/contact',
                'mobileUrl':
                    'http://192.168.1.1:3000/uploads/promo-cards/promo.webp',
              },
            },
          }),
          200,
        );
      }

      if (request.url.path.endsWith('/home-page/sections/45')) {
        return http.Response(
          jsonEncode({
            'status': 'SUCCESS',
            'message': 'OK',
            'data': {
              'id': 45,
              'sectionType': 'CATEGORY_PRODUCTS',
              'title': 'Ayurvedic Products',
              'categories': [
                {
                  'id': 74,
                  'name': 'ayurvedic kashayam',
                  'slug': 'ayurvedic-kashayam',
                  'products': [
                    {
                      'id': 70278,
                      'title': 'vaidyaratnam kashayam',
                      'slug': 'vaidyaratnam-kashayam',
                      'salePrice': '11.38',
                      'comparePrice': '14.23',
                      'stock': 1000,
                    },
                  ],
                },
              ],
            },
          }),
          200,
        );
      }

      return http.Response('Not found', 404);
    });

    final httpClient = HttpClient(
      client: mockClient,
      tokenStorage: InMemoryTokenStorage(),
      enableLogging: false,
    );
    final repo = HomeRepository(
      homeProvider: HomeProvider(httpClient: httpClient),
    );

    final shellsResult = await repo.getHomePageMinimal();
    expect(shellsResult, isA<Success<List<HomeSectionShell>>>());
    final shells = (shellsResult as Success<List<HomeSectionShell>>).data;
    expect(shells.map((s) => s.id), [45, 43]);
    expect(shells.first.title, 'Ayurvedic Products');

    final s43 = await repo.getHomePageSectionById(43);
    expect(s43, isA<Success<HomeSectionData>>());
    final s43Data = (s43 as Success<HomeSectionData>).data;
    expect(s43Data.sectionType, HomeSectionType.sliders);
    expect(s43Data.allHeroItems, hasLength(1));
    expect(s43Data.primaryPromo?.navigationLink, '/contact');

    final s45 = await repo.getHomePageSectionById(45);
    final s45Data = (s45 as Success<HomeSectionData>).data;
    expect(s45Data.categories.first.name, 'Ayurvedic Kashayam');
    final product = s45Data.categories.first.products.first;
    expect(product.title, 'Vaidyaratnam Kashayam');
    expect(product.effectivePrice, 11.38);
    expect(product.effectiveComparePrice, 14.23);
    expect(product.inStock, isTrue);

    httpClient.dispose();
  });

  testWidgets('HomeScreen renders dynamic Admin sections and SH-01 controls', (
    WidgetTester tester,
  ) async {
    final tokenStorage = InMemoryTokenStorage();
    final httpClient = HttpClient(
      tokenStorage: tokenStorage,
      enableLogging: false,
    );

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<ITokenStorage>.value(value: tokenStorage),
          Provider<HttpClient>.value(value: httpClient),
          Provider<IStartupRepository>.value(value: MockStartupRepository()),
          Provider<IHomeRepository>.value(value: MockHomeRepository()),
        ],
        child: App(
          initialLocation: DnRoutes.home.path,
          textThemeOverride: ThemeData.light().textTheme,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Deliver to: United States | USD'), findsOneWidget);
    expect(find.text('Search products, brands...'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Shop By Category in United States'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Shop By Category in United States'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Top Brands in United States'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Top Brands in United States'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Herbal Shampoo'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Herbal Shampoo'), findsOneWidget);
    expect(find.text('\$8.99'), findsOneWidget);

    await tester.tap(find.text('+ Add to cart').first);
    await tester.pump();
    expect(find.text('Added Herbal shampoo to cart'), findsOneWidget);
  });

  testWidgets('HomeScreen ProductCard fits narrow 360px screen without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final tokenStorage = InMemoryTokenStorage();
    final httpClient = HttpClient(
      tokenStorage: tokenStorage,
      enableLogging: false,
    );

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<ITokenStorage>.value(value: tokenStorage),
          Provider<HttpClient>.value(value: httpClient),
          Provider<IStartupRepository>.value(value: MockStartupRepository()),
          Provider<IHomeRepository>.value(value: MockHomeRepository()),
        ],
        child: App(
          initialLocation: DnRoutes.home.path,
          textThemeOverride: ThemeData.light().textTheme,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Natural Honey'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Natural Honey'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
