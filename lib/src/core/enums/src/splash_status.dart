/// Lifecycle states for Splash (AU-01) configuration bootstrap.
enum SplashStatus {
  initial,
  loading,
  ready,
}

extension SplashStatusExtension on SplashStatus {
  bool get isLoading => this == SplashStatus.loading;
  bool get isReady => this == SplashStatus.ready;
}
