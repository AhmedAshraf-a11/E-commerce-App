class ImageUtils {
  /// Validates and returns a safe image URL
  /// Returns a placeholder URL if the provided URL is invalid or empty
  static String getValidImageUrl(String? imageUrl, {String? fallbackText}) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return _getPlaceholderUrl(fallbackText ?? "No Image");
    }

    // Check if the URL is valid
    try {
      Uri.parse(imageUrl);
      return imageUrl;
    } catch (e) {
      return _getPlaceholderUrl(fallbackText ?? "Invalid URL");
    }
  }

  /// Generates a placeholder image URL with custom text
  static String _getPlaceholderUrl(String text) {
    return "https://via.placeholder.com/400x400/cccccc/666666?text=${Uri.encodeComponent(text)}";
  }

  /// Generates a placeholder image URL with custom dimensions and text
  static String getPlaceholderUrl(int width, int height, {String? text}) {
    final placeholderText = text ?? "No Image";
    return "https://via.placeholder.com/${width}x${height}/cccccc/666666?text=${Uri.encodeComponent(placeholderText)}";
  }
}

