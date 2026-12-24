// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class ProviderArgs {
  /// The URL to use for the DigitalOcean API.
  final pulumi.Input<String?>? apiEndpoint;

  /// The maximum number of retries on a failed API request.
  final pulumi.Input<int?>? httpRetryMax;

  /// The maximum wait time (in seconds) between failed API requests.
  final pulumi.Input<double?>? httpRetryWaitMax;

  /// The minimum wait time (in seconds) between failed API requests.
  final pulumi.Input<double?>? httpRetryWaitMin;

  /// The rate of requests per second to limit the HTTP client.
  final pulumi.Input<double?>? requestsPerSecond;

  /// The access key ID for Spaces API operations.
  final pulumi.Input<String?>? spacesAccessId;

  /// The URL to use for the DigitalOcean Spaces API.
  final pulumi.Input<String?>? spacesEndpoint;

  /// The secret access key for Spaces API operations.
  final pulumi.Input<String?>? spacesSecretKey;

  /// The token key for API operations.
  final pulumi.Input<String?>? token;

  /// Creates a new [ProviderArgs].
  /// [apiEndpoint] The URL to use for the DigitalOcean API.
  /// [httpRetryMax] The maximum number of retries on a failed API request.
  /// [httpRetryWaitMax] The maximum wait time (in seconds) between failed API requests.
  /// [httpRetryWaitMin] The minimum wait time (in seconds) between failed API requests.
  /// [requestsPerSecond] The rate of requests per second to limit the HTTP client.
  /// [spacesAccessId] The access key ID for Spaces API operations.
  /// [spacesEndpoint] The URL to use for the DigitalOcean Spaces API.
  /// [spacesSecretKey] The secret access key for Spaces API operations.
  /// [token] The token key for API operations.
  new({
    pulumi.Input<String?>? apiEndpoint,
    this.httpRetryMax,
    this.httpRetryWaitMax,
    this.httpRetryWaitMin,
    this.requestsPerSecond,
    this.spacesAccessId,
    this.spacesEndpoint,
    this.spacesSecretKey,
    this.token,
  }) : apiEndpoint =
           apiEndpoint ??
           pulumi.Input.fromValue('https://api.digitalocean.com');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiEndpoint': ?apiEndpoint,
      'httpRetryMax': ?httpRetryMax,
      'httpRetryWaitMax': ?httpRetryWaitMax,
      'httpRetryWaitMin': ?httpRetryWaitMin,
      'requestsPerSecond': ?requestsPerSecond,
      'spacesAccessId': ?spacesAccessId,
      'spacesEndpoint': ?spacesEndpoint,
      'spacesSecretKey': ?spacesSecretKey,
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiEndpoint: pulumi.decodeOptionalInput(
        map['apiEndpoint'],
        pulumi.decodeString,
      ),
      httpRetryMax: pulumi.decodeOptionalInput(
        map['httpRetryMax'],
        pulumi.decodeInt,
      ),
      httpRetryWaitMax: pulumi.decodeOptionalInput(
        map['httpRetryWaitMax'],
        pulumi.decodeNumber,
      ),
      httpRetryWaitMin: pulumi.decodeOptionalInput(
        map['httpRetryWaitMin'],
        pulumi.decodeNumber,
      ),
      requestsPerSecond: pulumi.decodeOptionalInput(
        map['requestsPerSecond'],
        pulumi.decodeNumber,
      ),
      spacesAccessId: pulumi.decodeOptionalInput(
        map['spacesAccessId'],
        pulumi.decodeString,
      ),
      spacesEndpoint: pulumi.decodeOptionalInput(
        map['spacesEndpoint'],
        pulumi.decodeString,
      ),
      spacesSecretKey: pulumi.decodeOptionalInput(
        map['spacesSecretKey'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
