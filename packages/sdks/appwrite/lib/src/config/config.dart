import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration values for the appwrite package.
class AppwriteConfig {
  const AppwriteConfig();

  String? _raw(String key) {
    final deployment = pulumi.Deployment.instance;
    return deployment.getConfig(key);
  }

  bool _isSecret(String key) {
    final deployment = pulumi.Deployment.instance;
    return deployment.isConfigSecret(key);
  }

  /// The project API key used for project-scoped resources. Can also be set with the APPWRITE_API_KEY environment variable.
  String? get apiKey {
    final raw = _raw('apiKey');
    return raw;
  }

  bool get apiKeyIsSecret => _isSecret('apiKey');

  /// The Appwrite API endpoint (e.g. https://cloud.appwrite.io/v1). Can also be set with the APPWRITE_ENDPOINT environment variable.
  String? get endpoint {
    final raw = _raw('endpoint');
    return raw;
  }

  bool get endpointIsSecret => _isSecret('endpoint');

  /// How long to wait for a single API response before giving up. Defaults to 120. The SDK's own default is 10 seconds, which is too short for operations the server completes inline, such as updating a connection pooler.
  int? get httpTimeoutSeconds {
    final raw = _raw('httpTimeoutSeconds');
    return (raw).toInt();
  }

  bool get httpTimeoutSecondsIsSecret => _isSecret('httpTimeoutSeconds');

  /// How many times to retry a request that failed for a reason likely to pass, such as a rate limit or a gateway error. Defaults to 5. Set to 0 to disable retrying. Rate-limited requests are retried whatever they were doing, because the server rejected them without acting; a create or update interrupted by a server error or a dropped connection is not retried, since the server may already have applied it and a second attempt would duplicate the resource. Note that Terraform applies resources in parallel, so raising both this and -parallelism against a rate-limited endpoint makes throttling more likely, not less.
  int? get maxRetries {
    final raw = _raw('maxRetries');
    return (raw).toInt();
  }

  bool get maxRetriesIsSecret => _isSecret('maxRetries');

  /// The organization API key used for organization-scoped resources and project API key management. Defaults to apiKey for backwards compatibility. Can also be set with the APPWRITE_ORGANIZATION_API_KEY environment variable.
  String? get organizationApiKey {
    final raw = _raw('organizationApiKey');
    return raw;
  }

  bool get organizationApiKeyIsSecret => _isSecret('organizationApiKey');

  /// The default Appwrite organization ID for organization-scoped resources. Can also be set with the APPWRITE_ORGANIZATION_ID environment variable. Can be overridden per-resource.
  String? get organizationId {
    final raw = _raw('organizationId');
    return raw;
  }

  bool get organizationIdIsSecret => _isSecret('organizationId');

  /// The default Appwrite project ID for all resources. Can also be set with the APPWRITE_PROJECT_ID environment variable. Can be overridden per-resource.
  String? get projectId {
    final raw = _raw('projectId');
    return raw;
  }

  bool get projectIdIsSecret => _isSecret('projectId');

  /// Accept self-signed SSL certificates. Useful for Appwrite Community Edition with self-signed certs. Defaults to false.
  bool? get selfSigned {
    final raw = _raw('selfSigned');
    return (raw).toBool();
  }

  bool get selfSignedIsSecret => _isSecret('selfSigned');
}

const config = AppwriteConfig();
