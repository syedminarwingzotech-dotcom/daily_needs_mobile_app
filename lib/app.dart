import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:daily_needs_mobile_app/src/core/providers/country_currency/country_currency_bloc.dart';
import 'package:daily_needs_mobile_app/src/core/routes/routes.dart';
import 'package:daily_needs_mobile_app/src/core/services/http_client.dart';
import 'package:daily_needs_mobile_app/src/core/services/token_storage.dart';
import 'package:daily_needs_mobile_app/src/core/utils/app_theme.dart';
import 'package:daily_needs_mobile_app/src/core/utils/flavor_config.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/startup_repository.dart';
import 'package:daily_needs_mobile_app/src/features/authentication/bloc/authentication_bloc.dart';
import 'package:daily_needs_mobile_app/src/features/authentication/bloc/authentication_event.dart';
import 'package:daily_needs_mobile_app/src/features/splash/bloc/splash_bloc.dart';

/// Root App widget providing global BLoCs (matching `sca-mobile-app/lib/app.dart`).
class App extends StatelessWidget {
  const App({super.key, this.initialLocation, this.textThemeOverride});

  final String? initialLocation;
  final TextTheme? textThemeOverride;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthenticationBloc>(
          create: (ctx) => AuthenticationBloc(
            tokenStorage: ctx.read<ITokenStorage>(),
            httpClient: ctx.read<HttpClient>(),
          ),
        ),
        BlocProvider<CountryCurrencyBloc>(
          create: (ctx) => CountryCurrencyBloc(ctx.read<IStartupRepository>()),
        ),
        BlocProvider<SplashBloc>(
          create: (ctx) => SplashBloc(
            startupRepository: ctx.read<IStartupRepository>(),
            authenticationBloc: ctx.read<AuthenticationBloc>(),
            countryCurrencyBloc: ctx.read<CountryCurrencyBloc>(),
          ),
        ),
      ],
      child: AppView(
        initialLocation: initialLocation,
        textThemeOverride: textThemeOverride,
      ),
    );
  }
}

/// Hosts the [GoRouter] and listens to global HTTP session-expiry events.
class AppView extends StatefulWidget {
  const AppView({super.key, this.initialLocation, this.textThemeOverride});

  final String? initialLocation;
  final TextTheme? textThemeOverride;

  @override
  State<AppView> createState() => _AppViewState();
}

class _AppViewState extends State<AppView> {
  late final GoRouter _router;
  StreamSubscription<void>? _sessionExpiredSubscription;
  bool _sessionExpiredSubscribed = false;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter(initialLocation: widget.initialLocation);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_sessionExpiredSubscribed) {
      _sessionExpiredSubscribed = true;
      final httpClient = context.read<HttpClient>();
      final authBloc = context.read<AuthenticationBloc>();
      _sessionExpiredSubscription = httpClient.sessionExpired.listen((_) {
        if (mounted) {
          authBloc.add(const AuthenticationLogoutRequested());
        }
      });
    }
  }

  @override
  void dispose() {
    _sessionExpiredSubscription?.cancel();
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final config = FlavorConfig.instance;

    return MaterialApp.router(
      title: config.appName,
      theme: AppTheme.buildLightTheme(
        textThemeOverride: widget.textThemeOverride,
      ),
      locale: const Locale('en'),
      supportedLocales: supportedLocales,
      localizationsDelegates: localizationsDelegates,
      routerConfig: _router,
    );
  }
}
