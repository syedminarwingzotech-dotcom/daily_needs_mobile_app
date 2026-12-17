import 'package:flutter/material.dart';

import 'package:daily_needs_mobile_app/src/core/utils/flavor_config.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final config = FlavorConfig.instance;

    return MaterialApp(
      title: config.appName,
      debugShowCheckedModeBanner: FlavorConfig.isDev(),
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF166534)),
        scaffoldBackgroundColor: const Color(0xFFF4F7F5),
      ),
      home: _PlaceholderHome(config: config),
    );
  }
}

class _PlaceholderHome extends StatelessWidget {
  const _PlaceholderHome({required this.config});

  final FlavorConfig config;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Daily Needs'),
              if (FlavorConfig.isDev()) ...[
                const SizedBox(height: 8),
                Text(
                  'DEV • ${config.apiBaseUrl}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
