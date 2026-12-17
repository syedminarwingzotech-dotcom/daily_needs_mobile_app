// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Daily Needs';

  @override
  String get appTagline => 'Indian favourites, delivered worldwide';

  @override
  String get devBadge => 'DEV';

  @override
  String get loadingStoreConfiguration => 'Loading store configuration...';

  @override
  String get serverUnreachable =>
      'Server unreachable. You can retry or continue.';

  @override
  String serverUnreachableWithUrl(String url) {
    return 'Server unreachable ($url). You can retry or continue.';
  }

  @override
  String get retry => 'Retry';

  @override
  String get continueAction => 'Continue';

  @override
  String get welcomeTitle => 'Welcome';

  @override
  String get welcomeBannerTitle => 'Welcome to Daily Needs';

  @override
  String get welcomeBannerSubtitle => 'Sign in for a better experience';

  @override
  String get welcomeBannerDescription => 'Shop Indian favourites worldwide';

  @override
  String get skip => 'Skip';

  @override
  String get signIn => 'Sign in';

  @override
  String get createAccount => 'Create account';

  @override
  String get browseAsGuest => 'Browse as guest';

  @override
  String get countryAndCurrency => 'Country & currency';

  @override
  String get trackYourOrder => 'Track your order';

  @override
  String get helpCentre => 'Help centre';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get tabHome => 'Home';

  @override
  String get tabCategories => 'Categories';

  @override
  String get tabSearch => 'Search';

  @override
  String get tabCart => 'Cart';

  @override
  String get tabAccount => 'Account';

  @override
  String get cartTitle => 'Shopping cart';

  @override
  String get accountTitle => 'My Account';

  @override
  String get pressBackAgainToExit => 'Press back again to exit';

  @override
  String deliverToPrefix(String countryLabel) {
    return 'Deliver to: $countryLabel';
  }

  @override
  String get noCountryOptionsLoaded => 'No country options loaded yet.';

  @override
  String phaseReadyTitle(String title) {
    return '$title ready';
  }

  @override
  String architectureAlignedSubtitle(String countryLabel) {
    return 'Architecture aligned ($countryLabel).';
  }

  @override
  String get addToCart => '+ Add to cart';

  @override
  String get outOfStock => 'Out of stock';

  @override
  String itemCount(int count) {
    return '$count items';
  }

  @override
  String get freeShippingUnlocked => 'You unlocked free shipping!';

  @override
  String freeShippingRemaining(String amount) {
    return 'Add $amount more for free shipping';
  }

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get decreaseQuantity => 'Decrease quantity';

  @override
  String get increaseQuantity => 'Increase quantity';

  @override
  String get searchProductsBrandsHint => 'Search products, brands...';

  @override
  String get seeAll => 'See All';

  @override
  String sectionTitleWithCountry(String title, String countryName) {
    return '$title in $countryName';
  }

  @override
  String addedToCart(String productTitle) {
    return 'Added $productTitle to cart';
  }

  @override
  String get homeEmptyTitle => 'No home sections available';

  @override
  String get homeEmptySubtitle => 'Pull down to refresh storefront content.';

  @override
  String openingLink(String link) {
    return 'Opening $link';
  }
}
