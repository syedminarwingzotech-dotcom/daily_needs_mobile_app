import 'package:flutter/foundation.dart';

/// Notifiers triggered when switching to or re-tapping bottom-nav tabs
/// (matching `sca-mobile-app/lib/src/core/utils/tab_refresh_notifier.dart`).
final ValueNotifier<int> homeRefreshNotifier = ValueNotifier<int>(0);
final ValueNotifier<int> categoriesRefreshNotifier = ValueNotifier<int>(0);
final ValueNotifier<int> searchRefreshNotifier = ValueNotifier<int>(0);
final ValueNotifier<int> cartRefreshNotifier = ValueNotifier<int>(0);
final ValueNotifier<int> accountRefreshNotifier = ValueNotifier<int>(0);
