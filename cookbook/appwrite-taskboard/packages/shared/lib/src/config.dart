/// Connection settings shared by the web, mobile, and server packages.
class AppwriteTaskboardConfig {
  const AppwriteTaskboardConfig({
    required this.endpoint,
    required this.projectId,
    required this.serverBaseUrl,
  });

  /// Appwrite API endpoint, e.g. `https://cloud.appwrite.io/v1`.
  final String endpoint;

  /// Appwrite project ID.
  final String projectId;

  /// Base URL of the Routed taskboard server (no trailing slash).
  final String serverBaseUrl;

  @override
  String toString() =>
      'AppwriteTaskboardConfig(endpoint: $endpoint, projectId: $projectId, '
      'serverBaseUrl: $serverBaseUrl)';
}
