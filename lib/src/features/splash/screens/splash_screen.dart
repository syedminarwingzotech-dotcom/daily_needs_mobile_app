import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:daily_needs_mobile_app/src/core/components/index.dart';
import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_routes.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/enums/index.dart';
import 'package:daily_needs_mobile_app/src/core/utils/asset_url.dart';
import 'package:daily_needs_mobile_app/src/core/utils/flavor_config.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';
import 'package:daily_needs_mobile_app/src/features/splash/bloc/splash_bloc.dart';
import 'package:daily_needs_mobile_app/src/features/splash/bloc/splash_event.dart';
import 'package:daily_needs_mobile_app/src/features/splash/bloc/splash_state.dart';

/// AU-01 / Splash screen matching Daily Needs wireframe specification.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SplashBloc>().add(const SplashBootstrapRequested());
  }

  void _handleContinue(SplashState state) {
    if (state.isAuthenticated || state.welcomeSeen) {
      context.goNamed(DnRoutes.home.name);
    } else {
      context.goNamed(DnRoutes.welcome.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<SplashBloc, SplashState>(
          builder: (context, state) {
            final logoUrl = resolveAssetUrl(state.settings?.logoImage);

            return Padding(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text(
                                l10n.appTitle,
                                style: DnTextStyle.h1
                                    .withColor(DnColors.textPrimary),
                              ),
                              const Spacer(),
                              if (FlavorConfig.isDev())
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: DnColors.primarySoft,
                                    borderRadius: BorderRadius.circular(
                                      AppConstants.pillRadius,
                                    ),
                                  ),
                                  child: Text(
                                    l10n.devBadge,
                                    style: DnTextStyle.overLine
                                        .withColor(DnColors.primary),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 36,
                            ),
                            decoration: BoxDecoration(
                              color: DnColors.primarySoft,
                              borderRadius: BorderRadius.circular(
                                AppConstants.bannerRadius,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (logoUrl != null) ...[
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: CachedNetworkImage(
                                      imageUrl: logoUrl,
                                      height: 44,
                                      fit: BoxFit.contain,
                                      errorWidget: (_, _, _) =>
                                          const SizedBox.shrink(),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                Text(
                                  l10n.appTitle,
                                  style: DnTextStyle.largeTitle
                                      .withColor(DnColors.primary),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  l10n.appTagline,
                                  style: DnTextStyle.body1
                                      .withColor(DnColors.textSecondary),
                                ),
                                if (state.status.isLoading) ...[
                                  const SizedBox(height: 24),
                                  Row(
                                    children: [
                                      const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: DnColors.primary,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        l10n.loadingStoreConfiguration,
                                        style: DnTextStyle.caption
                                            .withColor(DnColors.textSecondary),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ),
                          if (state.status.isReady && !state.apiHealthy) ...[
                            const SizedBox(height: 16),
                            DnInfoBanner(
                              icon: Icons.wifi_off_rounded,
                              iconColor: DnColors.warning,
                              message: FlavorConfig.isDev()
                                  ? l10n.serverUnreachableWithUrl(
                                      FlavorConfig.instance.apiBaseUrl,
                                    )
                                  : l10n.serverUnreachable,
                              actionLabel: l10n.retry,
                              onAction: () => context
                                  .read<SplashBloc>()
                                  .add(const SplashBootstrapRequested()),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  DnPrimaryButton(
                    text: l10n.continueAction,
                    onPressed: () => _handleContinue(state),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
