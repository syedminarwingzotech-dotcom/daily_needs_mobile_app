import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:daily_needs_mobile_app/src/core/components/index.dart';
import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/providers/country_currency/country_currency_bloc.dart';
import 'package:daily_needs_mobile_app/src/core/providers/country_currency/country_currency_event.dart';
import 'package:daily_needs_mobile_app/src/core/providers/country_currency/country_currency_state.dart';
import 'package:daily_needs_mobile_app/src/core/utils/tab_refresh_notifier.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';
import 'package:daily_needs_mobile_app/src/core/widgets/bottom_navigation.dart';
import 'package:daily_needs_mobile_app/src/core/widgets/country_selector.dart';
import 'package:daily_needs_mobile_app/src/core/widgets/empty_state.dart';

/// Persistent 5-tab application shell matching `sca-mobile-app` `AppShell`:
/// hosts `StatefulNavigationShell`, handles double-tap-back-to-exit, and
/// notifies tabs on re-selection.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.navigationShell,
    required this.currentRoute,
  });

  final StatefulNavigationShell navigationShell;
  final String? currentRoute;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  DateTime? _lastBackTime;

  void _onTabSelected(int index) {
    final isSameTab = index == widget.navigationShell.currentIndex;

    switch (index) {
      case 0:
        homeRefreshNotifier.value++;
        break;
      case 1:
        categoriesRefreshNotifier.value++;
        break;
      case 2:
        searchRefreshNotifier.value++;
        break;
      case 3:
        cartRefreshNotifier.value++;
        break;
      case 4:
        accountRefreshNotifier.value++;
        break;
    }

    widget.navigationShell.goBranch(index, initialLocation: isSameTab);
  }

  Future<void> _handleSystemBack() async {
    if (widget.navigationShell.currentIndex != 0) {
      widget.navigationShell.goBranch(0);
      return;
    }

    final now = DateTime.now();
    if (_lastBackTime == null ||
        now.difference(_lastBackTime!) > const Duration(seconds: 2)) {
      _lastBackTime = now;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.pressBackAgainToExit)),
        );
      }
      return;
    }

    if (!kIsWeb && Platform.isAndroid) {
      await SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _handleSystemBack();
        }
      },
      child: Scaffold(
        body: widget.navigationShell,
        bottomNavigationBar: BottomNavigation(
          currentIndex: widget.navigationShell.currentIndex,
          onTap: _onTabSelected,
        ),
      ),
    );
  }
}

/// Phase 1 placeholder screen for shell tabs before feature screens are built.
class TabPlaceholderScreen extends StatelessWidget {
  const TabPlaceholderScreen({
    super.key,
    required this.titleBuilder,
    this.showCountryBar = false,
  });

  final String Function(BuildContext context) titleBuilder;
  final bool showCountryBar;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final title = titleBuilder(context);
    final countryState = context.watch<CountryCurrencyBloc>().state;

    return Scaffold(
      appBar: DnAppBar(title: title, automaticallyImplyLeading: false),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (showCountryBar) ...[
                CountrySelector(
                  selected: countryState.active,
                  onTap: () => _showCountryPicker(context, countryState),
                ),
                const SizedBox(height: 16),
              ],
              Expanded(
                child: EmptyState(
                  title: l10n.phaseReadyTitle(title),
                  subtitle: l10n.architectureAlignedSubtitle(
                    countryState.active.displayLabel,
                  ),
                  icon: Icons.storefront_outlined,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCountryPicker(
    BuildContext context,
    CountryCurrencyState countryState,
  ) {
    if (countryState.options.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.noCountryOptionsLoaded)),
      );
      return;
    }

    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => ListView.separated(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        itemCount: countryState.options.length,
        separatorBuilder: (_, _) => const Divider(),
        itemBuilder: (_, index) {
          final option = countryState.options[index];
          final isSelected = option.countryId == countryState.active.countryId;
          return ListTile(
            minTileHeight: AppConstants.minTapTarget,
            title: Text(option.displayLabel),
            trailing: isSelected
                ? const Icon(Icons.check_circle, color: DnColors.primary)
                : null,
            onTap: () {
              context
                  .read<CountryCurrencyBloc>()
                  .add(CountrySelected(option));
              Navigator.of(sheetContext).pop();
            },
          );
        },
      ),
    );
  }
}
