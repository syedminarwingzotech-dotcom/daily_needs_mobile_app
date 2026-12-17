import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:daily_needs_mobile_app/src/core/components/index.dart';
import 'package:daily_needs_mobile_app/src/core/constants/app_constants.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_colors.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_routes.dart';
import 'package:daily_needs_mobile_app/src/core/constants/dn_text_style.dart';
import 'package:daily_needs_mobile_app/src/core/enums/index.dart';
import 'package:daily_needs_mobile_app/src/core/providers/country_currency/country_currency_bloc.dart';
import 'package:daily_needs_mobile_app/src/core/providers/country_currency/country_currency_event.dart';
import 'package:daily_needs_mobile_app/src/core/providers/country_currency/country_currency_state.dart';
import 'package:daily_needs_mobile_app/src/core/utils/tab_refresh_notifier.dart';
import 'package:daily_needs_mobile_app/src/core/utils/utils.dart';
import 'package:daily_needs_mobile_app/src/core/widgets/index.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/home_section.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/home_repository.dart';
import 'package:daily_needs_mobile_app/src/features/home/screens/home/bloc/home_bloc.dart';
import 'package:daily_needs_mobile_app/src/features/home/screens/home/bloc/home_event.dart';
import 'package:daily_needs_mobile_app/src/features/home/screens/home/bloc/home_state.dart';
import 'package:daily_needs_mobile_app/src/features/home/screens/home/views/home_brands_section.dart';
import 'package:daily_needs_mobile_app/src/features/home/screens/home/views/home_categories_section.dart';
import 'package:daily_needs_mobile_app/src/features/home/screens/home/views/home_category_products_section.dart';
import 'package:daily_needs_mobile_app/src/features/home/screens/home/views/home_section_skeleton.dart';
import 'package:daily_needs_mobile_app/src/features/home/screens/home/views/home_slider_section.dart';

/// SH-01 / Home screen rendering Admin-configured dynamic sections from
/// `/api/home-page/minimal` and `/api/home-page/sections/:id`.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeBloc>(
      create: (ctx) => HomeBloc(
        homeRepository: ctx.read<IHomeRepository>(),
      )..add(const HomeStarted()),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    homeRefreshNotifier.addListener(_onHomeTabRetapped);
  }

  void _onHomeTabRetapped() {
    if (!mounted) return;
    if (_scrollController.hasClients && _scrollController.offset > 0) {
      _scrollController.animateTo(
        0,
        duration: AppConstants.mediumAnimation,
        curve: Curves.easeOut,
      );
    }
    context.read<HomeBloc>().add(const HomeRefreshed());
  }

  @override
  void dispose() {
    homeRefreshNotifier.removeListener(_onHomeTabRetapped);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final countryState = context.watch<CountryCurrencyBloc>().state;

    return Scaffold(
      appBar: DnAppBar(
        title: l10n.tabHome,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            _HomeTopControls(
              countryState: countryState,
              onCountryTap: () => _showCountryPicker(context, countryState),
              onSearchTap: () => context.goNamed(DnRoutes.search.name),
            ),
            Expanded(
              child: BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  if (state.status.isLoading && state.shells.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: const [
                        HomeSectionSkeleton(
                          sectionType: HomeSectionType.sliders,
                        ),
                        HomeSectionSkeleton(
                          sectionType: HomeSectionType.categories,
                        ),
                        HomeSectionSkeleton(
                          sectionType: HomeSectionType.categoryProducts,
                        ),
                      ],
                    );
                  }

                  if (state.status.isFailure && state.shells.isEmpty) {
                    return ErrorState(
                      message: state.errorMessage ?? l10n.somethingWentWrong,
                      onRetry: () =>
                          context.read<HomeBloc>().add(const HomeStarted()),
                    );
                  }

                  if (state.shells.isEmpty) {
                    return RefreshIndicator(
                      onRefresh: () async =>
                          context.read<HomeBloc>().add(const HomeRefreshed()),
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(
                            height: 360,
                            child: EmptyState(
                              title: l10n.homeEmptyTitle,
                              subtitle: l10n.homeEmptySubtitle,
                              icon: Icons.storefront_outlined,
                              actionLabel: l10n.retry,
                              onAction: () => context
                                  .read<HomeBloc>()
                                  .add(const HomeRefreshed()),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async =>
                        context.read<HomeBloc>().add(const HomeRefreshed()),
                    child: ListView.builder(
                      controller: _scrollController,
                      cacheExtent: 350,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 24),
                      itemCount: state.shells.length,
                      itemBuilder: (context, index) {
                        final shell = state.shells[index];
                        return _LazyHomeSection(
                          key: ValueKey('home_section_${shell.id}'),
                          shell: shell,
                          sectionStatus: state.statusForSection(shell.id),
                          sectionData: state.sectionFor(shell.id),
                          errorMessage: state.sectionErrorsById[shell.id],
                          countryState: countryState,
                          onRequestSection: () => context
                              .read<HomeBloc>()
                              .add(HomeSectionRequested(shell.id)),
                          onNavigateLink: (link) =>
                              _handleNavigationLink(context, link),
                          onAddToCart: (product) =>
                              _handleAddToCart(context, product),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleNavigationLink(BuildContext context, String link) {
    final normalized = link.toLowerCase();
    if (normalized.startsWith('/collections/')) {
      context.goNamed(DnRoutes.categories.name);
      return;
    }
    if (normalized.startsWith('/vendor/')) {
      context.goNamed(DnRoutes.search.name);
      return;
    }
    if (normalized.startsWith('/contact')) {
      context.goNamed(DnRoutes.account.name);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.openingLink(link))),
    );
  }

  void _handleAddToCart(BuildContext context, HomeProductItem product) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.addedToCart(product.title))),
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

class _HomeTopControls extends StatelessWidget {
  const _HomeTopControls({
    required this.countryState,
    required this.onCountryTap,
    required this.onSearchTap,
  });

  final CountryCurrencyState countryState;
  final VoidCallback onCountryTap;
  final VoidCallback onSearchTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DnColors.white,
      padding: const EdgeInsets.fromLTRB(
        AppConstants.defaultPadding,
        4,
        AppConstants.defaultPadding,
        12,
      ),
      child: Column(
        children: [
          CountrySelector(
            selected: countryState.active,
            onTap: onCountryTap,
          ),
          const SizedBox(height: 6),
          InkWell(
            onTap: onSearchTap,
            borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
            child: Container(
              height: AppConstants.minTapTarget,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: DnColors.surfaceMuted,
                borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.search_rounded,
                    color: DnColors.textMuted,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      context.l10n.searchProductsBrandsHint,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: DnTextStyle.body2.withColor(DnColors.textMuted),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LazyHomeSection extends StatefulWidget {
  const _LazyHomeSection({
    super.key,
    required this.shell,
    required this.sectionStatus,
    required this.sectionData,
    required this.errorMessage,
    required this.countryState,
    required this.onRequestSection,
    required this.onNavigateLink,
    required this.onAddToCart,
  });

  final HomeSectionShell shell;
  final ApiRequestStatus sectionStatus;
  final HomeSectionData? sectionData;
  final String? errorMessage;
  final CountryCurrencyState countryState;
  final VoidCallback onRequestSection;
  final ValueChanged<String> onNavigateLink;
  final ValueChanged<HomeProductItem> onAddToCart;

  @override
  State<_LazyHomeSection> createState() => _LazyHomeSectionState();
}

class _LazyHomeSectionState extends State<_LazyHomeSection> {
  @override
  void initState() {
    super.initState();
    if (widget.sectionStatus.isInitial) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.sectionStatus.isInitial) {
          widget.onRequestSection();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.shell.sectionType == HomeSectionType.unknown) {
      return const SizedBox.shrink();
    }

    if (widget.sectionStatus.isFailure && widget.sectionData == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
          vertical: 8,
        ),
        child: DnInfoBanner(
          icon: Icons.error_outline_rounded,
          iconColor: DnColors.error,
          message: widget.errorMessage ?? context.l10n.somethingWentWrong,
          actionLabel: context.l10n.retry,
          onAction: widget.onRequestSection,
        ),
      );
    }

    if (widget.sectionData == null || widget.sectionStatus.isLoading) {
      return HomeSectionSkeleton(sectionType: widget.shell.sectionType);
    }

    final data = widget.sectionData!;
    final countryName = widget.countryState.active.countryName;

    return switch (data.sectionType) {
      HomeSectionType.sliders || HomeSectionType.banners => HomeSliderSection(
          section: data,
          onNavigateLink: widget.onNavigateLink,
        ),
      HomeSectionType.categories => HomeCategoriesSection(
          section: data,
          countryName: countryName,
          onCategoryTap: (cat) =>
              widget.onNavigateLink('/collections/${cat.slug}'),
        ),
      HomeSectionType.brands => HomeBrandsSection(
          section: data,
          countryName: countryName,
          onBrandTap: (brand) =>
              widget.onNavigateLink('/vendor/${brand.slug}'),
        ),
      HomeSectionType.categoryProducts => HomeCategoryProductsSection(
          section: data,
          countryName: countryName,
          formatPrice: widget.countryState.formatPrice,
          onSeeAllCategory: (cat) =>
              widget.onNavigateLink('/collections/${cat.slug}'),
          onProductTap: (product) =>
              widget.onNavigateLink('/product-detail/${product.slug}'),
          onAddToCart: widget.onAddToCart,
        ),
      HomeSectionType.unknown => const SizedBox.shrink(),
    };
  }
}
