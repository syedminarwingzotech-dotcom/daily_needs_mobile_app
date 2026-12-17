import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:daily_needs_mobile_app/src/core/services/http_client.dart';
import 'package:daily_needs_mobile_app/src/core/services/token_storage.dart';

void main() {
  test('HttpClient injects Origin, Bearer token, and query parameters', () async {
    final tokenStorage = InMemoryTokenStorage();
    await tokenStorage.setAccessToken('abc-123');

    late http.Request captured;
    final mockClient = MockClient((request) async {
      captured = request;
      return http.Response(jsonEncode({'status': 'SUCCESS'}), 200);
    });

    final client = HttpClient(
      client: mockClient,
      tokenStorage: tokenStorage,
      siteBaseUrl: 'https://dailyneedsworld.com',
      enableLogging: false,
    );

    final response = await client.get(
      'https://dailyneedsworld.com/api/products',
      queryParams: {'page': 2, 'limit': 20},
    );

    expect(response.statusCode, 200);
    expect(captured.headers['Origin'], 'https://dailyneedsworld.com');
    expect(captured.headers['Authorization'], 'Bearer abc-123');
    expect(captured.url.queryParameters['page'], '2');
    expect(captured.url.queryParameters['limit'], '20');
    client.dispose();
  });

  test('HttpClient emits sessionExpired and clears tokens on 401', () async {
    final tokenStorage = InMemoryTokenStorage();
    await tokenStorage.setAccessToken('expired-jwt');

    final mockClient = MockClient((_) async => http.Response('Unauthorized', 401));
    final client = HttpClient(
      client: mockClient,
      tokenStorage: tokenStorage,
      siteBaseUrl: 'https://dailyneedsworld.com',
      enableLogging: false,
    );

    var expiredCount = 0;
    client.sessionExpired.listen((_) => expiredCount++);

    final response = await client.get('https://dailyneedsworld.com/api/users');
    await Future<void>.delayed(Duration.zero);

    expect(response.statusCode, 401);
    expect(expiredCount, 1);
    expect(await tokenStorage.getAccessToken(), isNull);
    client.dispose();
  });
}
