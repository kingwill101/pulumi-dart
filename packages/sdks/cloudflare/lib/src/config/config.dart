// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration values for the cloudflare package.
class CloudflareConfig {
  const CloudflareConfig();

  String? _raw(String key) {
    final deployment = pulumi.Deployment.instance;
    return deployment.getConfig(key);
  }

  bool _isSecret(String key) {
    final deployment = pulumi.Deployment.instance;
    return deployment.isConfigSecret(key);
  }

  /// The API key for operations. Alternatively, can be configured using the `CLOUDFLARE_API_KEY` environment variable. API keys are [now considered legacy by Cloudflare](https://developers.cloudflare.com/fundamentals/api/get-started/keys/#limitations), API tokens should be used instead. Must provide only one of `apiKey`, `apiToken`, `apiUserServiceKey`.
  String? get apiKey {
    final raw = _raw('apiKey');
    return raw;
  }

  bool get apiKeyIsSecret => _isSecret('apiKey');

  /// The API Token for operations. Alternatively, can be configured using the `CLOUDFLARE_API_TOKEN` environment variable. Must provide only one of `apiKey`, `apiToken`, `apiUserServiceKey`.
  String? get apiToken {
    final raw = _raw('apiToken');
    return raw;
  }

  bool get apiTokenIsSecret => _isSecret('apiToken');

  /// A special Cloudflare API key good for a restricted set of endpoints. Alternatively, can be configured using the `CLOUDFLARE_API_USER_SERVICE_KEY` environment variable. Must provide only one of `apiKey`, `apiToken`, `apiUserServiceKey`.
  String? get apiUserServiceKey {
    final raw = _raw('apiUserServiceKey');
    return raw;
  }

  bool get apiUserServiceKeyIsSecret => _isSecret('apiUserServiceKey');

  /// Value to override the default HTTP client base URL. Alternatively, can be configured using the `baseUrl` environment variable.
  String? get baseUrl {
    final raw = _raw('baseUrl');
    return raw;
  }

  bool get baseUrlIsSecret => _isSecret('baseUrl');

  /// A registered Cloudflare email address. Alternatively, can be configured using the `CLOUDFLARE_EMAIL` environment variable. Required when using `apiKey`. Conflicts with `apiToken`.
  String? get email {
    final raw = _raw('email');
    return raw;
  }

  bool get emailIsSecret => _isSecret('email');

  /// Maximum retry delay in whole seconds. Defaults to 30. Must be at least min_backoff. A `Retry-After` or `Retry-After-Ms` header from the API takes precedence and is not capped. Alternatively, can be configured using the `CLOUDFLARE_V5_MAX_BACKOFF` environment variable. Explicit configuration takes precedence. Legacy v4 request-policy environment variables are ignored.
  int? get maxBackoff {
    final raw = _raw('maxBackoff');
    return (raw).toInt();
  }

  bool get maxBackoffIsSecret => _isSecret('maxBackoff');

  /// Initial retry delay in whole seconds. Defaults to 1. The delay doubles on each retry up to max_backoff, less up to a quarter of it as jitter. A `Retry-After` or `Retry-After-Ms` header from the API takes precedence. Set both minBackoff and maxBackoff to 0 for immediate retries. Alternatively, can be configured using the `CLOUDFLARE_V5_MIN_BACKOFF` environment variable. Explicit configuration takes precedence. Legacy v4 request-policy environment variables are ignored.
  int? get minBackoff {
    final raw = _raw('minBackoff');
    return (raw).toInt();
  }

  bool get minBackoffIsSecret => _isSecret('minBackoff');

  /// Maximum retries after the initial attempt (0 through 35) for connection errors and 408, 409, 429 and 5xx responses. Defaults to 4. Set to 0 to turn retries off. The upper bound prevents duration overflow in the current SDK's connection-error backoff. Alternatively, can be configured using the `CLOUDFLARE_V5_RETRIES` environment variable. Explicit configuration takes precedence. Legacy v4 request-policy environment variables are ignored.
  int? get retries {
    final raw = _raw('retries');
    return (raw).toInt();
  }

  bool get retriesIsSecret => _isSecret('retries');

  /// Requests per second, shared by every resource, data source and retry in this provider instance, with a burst of one. Defaults to 4, which matches the API limit of 1200 requests per 5 minutes per user. Set to 0 to turn pacing off. Alternatively, can be configured using the `CLOUDFLARE_V5_RPS` environment variable. Explicit configuration takes precedence. Legacy v4 request-policy environment variables are ignored.
  int? get rps {
    final raw = _raw('rps');
    return (raw).toInt();
  }

  bool get rpsIsSecret => _isSecret('rps');

  /// A value appended to the HTTP User Agent sent with every API call, used to identify the tool making the request. Defaults to `pulumi/&lt;version&gt;`. Set it to a value of your own to identify your traffic differently, or to the empty string to remove the Pulumi identifier entirely. Alternatively, can be configured using the `CLOUDFLARE_USER_AGENT_OPERATOR_SUFFIX` environment variable.
  String? get userAgentOperatorSuffix {
    final raw = _raw('userAgentOperatorSuffix');
    return raw;
  }

  bool get userAgentOperatorSuffixIsSecret =>
      _isSecret('userAgentOperatorSuffix');
}

const config = CloudflareConfig();
