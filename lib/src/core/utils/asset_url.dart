import 'package:daily_needs_mobile_app/src/core/utils/flavor_config.dart';

final RegExp _privateUploadOriginPattern = RegExp(
  r'^https?://(?:localhost|127\.0\.0\.1|10(?:\.\d{1,3}){3}|192\.168(?:\.\d{1,3}){2}|172\.(?:1[6-9]|2\d|3[0-1])(?:\.\d{1,3}){2})(?::\d+)?(/.*)$',
  caseSensitive: false,
);

/// Resolves backend image/asset paths (absolute URLs or relative `/uploads`,
/// `/cdn`, `/images` paths) into clean URLs using [FlavorConfig.mediaBaseUrl].
///
/// Handles real backend quirks observed in `ecommerce-api`:
/// - Trims trailing whitespace
/// - Rejects placeholder `/null` or `/undefined` paths
/// - Collapses duplicate `//` in URL paths
/// - Rewrites stale LAN/localhost upload origins (e.g. `192.168.1.1:3000`)
///   to [FlavorConfig.mediaBaseUrl] while leaving external CDNs intact.
String? resolveAssetUrl(String? path) {
  if (path == null) return null;
  final trimmed = path.trim();
  if (trimmed.isEmpty) return null;

  if (trimmed.startsWith('data:')) {
    return trimmed;
  }

  final lower = trimmed.toLowerCase();
  if (lower.endsWith('/null') || lower.endsWith('/undefined')) {
    return null;
  }

  final privateMatch = _privateUploadOriginPattern.firstMatch(trimmed);
  if (privateMatch != null) {
    final relativePath = _collapsePathSlashes(privateMatch.group(1)!);
    if (_isInvalidTail(relativePath)) return null;
    if (relativePath.startsWith('/uploads') ||
        relativePath.startsWith('/cdn') ||
        relativePath.startsWith('/images')) {
      return '${FlavorConfig.instance.mediaBaseUrl}$relativePath';
    }
  }

  if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
    final uri = Uri.tryParse(trimmed);
    if (uri == null) return trimmed;
    final cleanPath = _collapsePathSlashes(uri.path);
    if (_isInvalidTail(cleanPath)) return null;
    return uri.replace(path: cleanPath).toString();
  }

  final normalized =
      _collapsePathSlashes(trimmed.startsWith('/') ? trimmed : '/$trimmed');
  if (_isInvalidTail(normalized)) return null;
  return '${FlavorConfig.instance.mediaBaseUrl}$normalized';
}

String _collapsePathSlashes(String path) =>
    path.replaceAll(RegExp(r'/{2,}'), '/');

bool _isInvalidTail(String path) {
  final lower = path.toLowerCase();
  return lower.endsWith('/null') || lower.endsWith('/undefined');
}
