// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CORS details.
class const CorsRuleResponse({
  /// The request headers that the origin domain may specify on the CORS request.
  final pulumi.Input<List<String>?>? allowedHeaders,

  /// The methods (HTTP request verbs) that the origin domain may use for a CORS request.
  final pulumi.Input<List<String>?>? allowedMethods,

  /// The origin domains that are permitted to make a request against the service via CORS.
  required final pulumi.Input<List<String>> allowedOrigins,

  /// The response headers to expose to CORS clients.
  final pulumi.Input<List<String>?>? exposedHeaders,

  /// The number of seconds that the client/browser should cache a preflight response.
  final pulumi.Input<int?>? maxAgeInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedHeaders': ?allowedHeaders,
      'allowedMethods': ?allowedMethods,
      'allowedOrigins': allowedOrigins,
      'exposedHeaders': ?exposedHeaders,
      'maxAgeInSeconds': ?maxAgeInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedHeaders: pulumi.decodeOptionalInput(
        map['allowedHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedMethods: pulumi.decodeOptionalInput(
        map['allowedMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedOrigins: pulumi.decodeInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exposedHeaders: pulumi.decodeOptionalInput(
        map['exposedHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxAgeInSeconds: pulumi.decodeOptionalInput(
        map['maxAgeInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
