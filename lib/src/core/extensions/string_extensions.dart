/// String formatting helpers matching CSS `capitalize` behavior in `ecommerce-user-site`.
extension StringFormattingExtension on String {
  /// Capitalizes each whitespace-separated word. All-uppercase words longer
  /// than 3 characters (e.g. `AYURVEDIC`) are converted to Title Case while
  /// short acronyms (e.g. `USD`, `SPF`) are preserved.
  String toTitleCase() {
    final trimmed = trim();
    if (trimmed.isEmpty) return trimmed;

    return trimmed.split(RegExp(r'\s+')).map((word) {
      if (word.isEmpty) return word;
      final isLongAllCaps =
          word.length > 3 && word == word.toUpperCase() && word != word.toLowerCase();
      final tail = isLongAllCaps
          ? word.substring(1).toLowerCase()
          : word.substring(1);
      return '${word[0].toUpperCase()}$tail';
    }).join(' ');
  }
}
