// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class const ProviderArgs({
  /// The API key for operations. Alternatively, can be configured using the `CLOUDFLARE_API_KEY` environment variable. API keys are [now considered legacy by Cloudflare](https://developers.cloudflare.com/fundamentals/api/get-started/keys/#limitations), API tokens should be used instead. Must provide only one of `apiKey`, `apiToken`, `apiUserServiceKey`.
  final pulumi.Input<String?>? apiKey,

  /// The API Token for operations. Alternatively, can be configured using the `CLOUDFLARE_API_TOKEN` environment variable. Must provide only one of `apiKey`, `apiToken`, `apiUserServiceKey`.
  final pulumi.Input<String?>? apiToken,

  /// A special Cloudflare API key good for a restricted set of endpoints. Alternatively, can be configured using the `CLOUDFLARE_API_USER_SERVICE_KEY` environment variable. Must provide only one of `apiKey`, `apiToken`, `apiUserServiceKey`.
  final pulumi.Input<String?>? apiUserServiceKey,

  /// Value to override the default HTTP client base URL. Alternatively, can be configured using the `baseUrl` environment variable.
  final pulumi.Input<String?>? baseUrl,

  /// A registered Cloudflare email address. Alternatively, can be configured using the `CLOUDFLARE_EMAIL` environment variable. Required when using `apiKey`. Conflicts with `apiToken`.
  final pulumi.Input<String?>? email,

  /// Maximum retry delay in whole seconds. Defaults to 30. Must be at least min_backoff. A `Retry-After` or `Retry-After-Ms` header from the API takes precedence and is not capped. Alternatively, can be configured using the `CLOUDFLARE_V5_MAX_BACKOFF` environment variable. Explicit configuration takes precedence. Legacy v4 request-policy environment variables are ignored.
  final pulumi.Input<int?>? maxBackoff,

  /// Initial retry delay in whole seconds. Defaults to 1. The delay doubles on each retry up to max_backoff, less up to a quarter of it as jitter. A `Retry-After` or `Retry-After-Ms` header from the API takes precedence. Set both minBackoff and maxBackoff to 0 for immediate retries. Alternatively, can be configured using the `CLOUDFLARE_V5_MIN_BACKOFF` environment variable. Explicit configuration takes precedence. Legacy v4 request-policy environment variables are ignored.
  final pulumi.Input<int?>? minBackoff,

  /// Maximum retries after the initial attempt (0 through 35) for connection errors and 408, 409, 429 and 5xx responses. Defaults to 4. Set to 0 to turn retries off. The upper bound prevents duration overflow in the current SDK's connection-error backoff. Alternatively, can be configured using the `CLOUDFLARE_V5_RETRIES` environment variable. Explicit configuration takes precedence. Legacy v4 request-policy environment variables are ignored.
  final pulumi.Input<int?>? retries,

  /// Requests per second, shared by every resource, data source and retry in this provider instance, with a burst of one. Defaults to 4, which matches the API limit of 1200 requests per 5 minutes per user. Set to 0 to turn pacing off. Alternatively, can be configured using the `CLOUDFLARE_V5_RPS` environment variable. Explicit configuration takes precedence. Legacy v4 request-policy environment variables are ignored.
  final pulumi.Input<int?>? rps,

  /// A value appended to the HTTP User Agent sent with every API call, used to identify the tool making the request. Defaults to `pulumi/&lt;version&gt;`. Set it to a value of your own to identify your traffic differently, or to the empty string to remove the Pulumi identifier entirely. Alternatively, can be configured using the `CLOUDFLARE_USER_AGENT_OPERATOR_SUFFIX` environment variable.
  final pulumi.Input<String?>? userAgentOperatorSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'apiToken': ?apiToken,
      'apiUserServiceKey': ?apiUserServiceKey,
      'baseUrl': ?baseUrl,
      'email': ?email,
      'maxBackoff': ?maxBackoff,
      'minBackoff': ?minBackoff,
      'retries': ?retries,
      'rps': ?rps,
      'userAgentOperatorSuffix': ?userAgentOperatorSuffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      apiToken: pulumi.decodeOptionalInput(
        map['apiToken'],
        pulumi.decodeString,
      ),
      apiUserServiceKey: pulumi.decodeOptionalInput(
        map['apiUserServiceKey'],
        pulumi.decodeString,
      ),
      baseUrl: pulumi.decodeOptionalInput(map['baseUrl'], pulumi.decodeString),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      maxBackoff: pulumi.decodeOptionalInput(
        map['maxBackoff'],
        pulumi.decodeInt,
      ),
      minBackoff: pulumi.decodeOptionalInput(
        map['minBackoff'],
        pulumi.decodeInt,
      ),
      retries: pulumi.decodeOptionalInput(map['retries'], pulumi.decodeInt),
      rps: pulumi.decodeOptionalInput(map['rps'], pulumi.decodeInt),
      userAgentOperatorSuffix: pulumi.decodeOptionalInput(
        map['userAgentOperatorSuffix'],
        pulumi.decodeString,
      ),
    );
  }
}
