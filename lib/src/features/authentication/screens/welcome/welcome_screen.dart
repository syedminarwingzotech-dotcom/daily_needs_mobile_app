import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:daily_needs_mobile_app/src/core/components/index.dart';
import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_routes.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/providers/country_currency/country_currency_bloc.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';
import 'package:daily_needs_mobile_app/src/features/splash/bloc/splash_bloc.dart';
import 'package:daily_needs_mobile_app/src/features/splash/bloc/splash_event.dart';

/// AU-02 / Welcome screen allowing sign in, account creation, or skip to browse.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _skipToBrowse(BuildContext context) {
    context.read<SplashBloc>().add(const SplashWelcomeMarkedSeen());
    context.goNamed(DnRoutes.home.name);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final countryState = context.watch<CountryCurrencyBloc>().state;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          children: [
            Row(
              children: [
                Text(
                  l10n.welcomeTitle,
                  style: DnTextStyle.h1.withColor(DnColors.textPrimary),
                ),
                const Spacer(),
                DnTextButton(
                  text: l10n.skip,
                  onPressed: () => _skipToBrowse(context),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: DnColors.primarySoft,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.welcomeBannerTitle,
                    style: DnTextStyle.h2.bold.withColor(DnColors.primary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.welcomeBannerSubtitle,
                    style: DnTextStyle.body2.withColor(DnColors.textPrimary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.welcomeBannerDescription,
                    style: DnTextStyle.body2.withColor(DnColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            DnPrimaryButton(
              text: l10n.signIn,
              onPressed: () => _skipToBrowse(context),
            ),
            const SizedBox(height: 12),
            DnBorderedButton(
              text: l10n.createAccount,
              onPressed: () => _skipToBrowse(context),
            ),
            const SizedBox(height: 20),
            DnCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  ListTile(
                    minTileHeight: AppConstants.minTapTarget,
                    title: Text(l10n.countryAndCurrency),
                    subtitle: Text(countryState.active.displayLabel),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _skipToBrowse(context),
                  ),
                  const Divider(),
                  ListTile(
                    minTileHeight: AppConstants.minTapTarget,
                    title: Text(l10n.trackYourOrder),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _skipToBrowse(context),
                  ),
                  const Divider(),
                  ListTile(
                    minTileHeight: AppConstants.minTapTarget,
                    title: Text(l10n.helpCentre),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _skipToBrowse(context),
                  ),
                  const Divider(),
                  ListTile(
                    minTileHeight: AppConstants.minTapTarget,
                    title: Text(l10n.privacyPolicy),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _skipToBrowse(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: DnTextButton(
                text: l10n.browseAsGuest,
                onPressed: () => _skipToBrowse(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
