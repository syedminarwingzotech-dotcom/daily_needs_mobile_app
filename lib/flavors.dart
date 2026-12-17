/// Represents the available app flavors (environments).
enum Flavor {
  /// Development environment flavor.
  dev,

  /// Production environment flavor.
  prod,
}

// ignore: avoid_classes_with_only_static_members
/// Provides utilities for retrieving flavor-specific information.
class F {
  /// The current application flavor.
  static late Flavor appFlavor;

  /// The name of the current [appFlavor].
  static String get name => appFlavor.name;

  /// The display title for the current [appFlavor].
  static String get title {
    switch (appFlavor) {
      case Flavor.dev:
        return 'Daily Needs Dev';
      case Flavor.prod:
        return 'Daily Needs';
    }
  }
}
