import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class const ProviderArgs({
  /// The project API key used for project-scoped resources. Can also be set with the APPWRITE_API_KEY environment variable.
  final pulumi.Input<String?>? apiKey,

  /// The Appwrite API endpoint (e.g. https://cloud.appwrite.io/v1). Can also be set with the APPWRITE_ENDPOINT environment variable.
  final pulumi.Input<String?>? endpoint,

  /// How long to wait for a single API response before giving up. Defaults to 120. The SDK's own default is 10 seconds, which is too short for operations the server completes inline, such as updating a connection pooler.
  final pulumi.Input<int?>? httpTimeoutSeconds,

  /// How many times to retry a request that failed for a reason likely to pass, such as a rate limit or a gateway error. Defaults to 5. Set to 0 to disable retrying. Rate-limited requests are retried whatever they were doing, because the server rejected them without acting; a create or update interrupted by a server error or a dropped connection is not retried, since the server may already have applied it and a second attempt would duplicate the resource. Note that Terraform applies resources in parallel, so raising both this and -parallelism against a rate-limited endpoint makes throttling more likely, not less.
  final pulumi.Input<int?>? maxRetries,

  /// The organization API key used for organization-scoped resources and project API key management. Defaults to apiKey for backwards compatibility. Can also be set with the APPWRITE_ORGANIZATION_API_KEY environment variable.
  final pulumi.Input<String?>? organizationApiKey,

  /// The default Appwrite organization ID for organization-scoped resources. Can also be set with the APPWRITE_ORGANIZATION_ID environment variable. Can be overridden per-resource.
  final pulumi.Input<String?>? organizationId,

  /// The default Appwrite project ID for all resources. Can also be set with the APPWRITE_PROJECT_ID environment variable. Can be overridden per-resource.
  final pulumi.Input<String?>? projectId,

  /// Accept self-signed SSL certificates. Useful for Appwrite Community Edition with self-signed certs. Defaults to false.
  final pulumi.Input<bool?>? selfSigned,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'endpoint': ?endpoint,
      'httpTimeoutSeconds': ?httpTimeoutSeconds,
      'maxRetries': ?maxRetries,
      'organizationApiKey': ?organizationApiKey,
      'organizationId': ?organizationId,
      'projectId': ?projectId,
      'selfSigned': ?selfSigned,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      httpTimeoutSeconds: pulumi.decodeOptionalInput(
        map['httpTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      maxRetries: pulumi.decodeOptionalInput(
        map['maxRetries'],
        pulumi.decodeInt,
      ),
      organizationApiKey: pulumi.decodeOptionalInput(
        map['organizationApiKey'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      selfSigned: pulumi.decodeOptionalInput(
        map['selfSigned'],
        pulumi.decodeBool,
      ),
    );
  }
}
