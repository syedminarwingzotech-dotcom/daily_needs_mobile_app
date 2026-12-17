/// Name and path pair representing an application route (matching `CrcRoutes`).
class AppRoute {
  const AppRoute(this.name, this.path);

  final String name;
  final String path;
}

/// Centralized route constants for Daily Needs.
class DnRoutes {
  DnRoutes._();

  static const AppRoute splash = AppRoute('splash', '/splash');
  static const AppRoute welcome = AppRoute('welcome', '/welcome');

  static const AppRoute home = AppRoute('home', '/home');
  static const AppRoute categories = AppRoute('categories', '/categories');
  static const AppRoute search = AppRoute('search', '/search');
  static const AppRoute cart = AppRoute('cart', '/cart');
  static const AppRoute account = AppRoute('account', '/account');
}
