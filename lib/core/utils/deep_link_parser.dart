class DeepLinkParser {
  static String? getModelId(Uri uri) {
    if (uri.scheme == 'aiexplorer' && uri.host == 'model') {
      final pathSegments = uri.pathSegments;
      if (pathSegments.isNotEmpty) {
        return pathSegments[0];
      }
    }
    // Handle https://aiexplorer.com/model/{id} if needed later
    return null;
  }

  static String buildModelShareUrl(String modelId) {
    return 'aiexplorer://model/$modelId';
  }
}
