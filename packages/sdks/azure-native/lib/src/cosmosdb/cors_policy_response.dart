// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The CORS policy for the Cosmos DB database account.
class const CorsPolicyResponse({
  /// The request headers that the origin domain may specify on the CORS request.
  final pulumi.Input<String?>? allowedHeaders,

  /// The methods (HTTP request verbs) that the origin domain may use for a CORS request.
  final pulumi.Input<String?>? allowedMethods,

  /// The origin domains that are permitted to make a request against the service via CORS.
  required final pulumi.Input<String> allowedOrigins,

  /// The response headers that may be sent in the response to the CORS request and exposed by the browser to the request issuer.
  final pulumi.Input<String?>? exposedHeaders,

  /// The maximum amount time that a browser should cache the preflight OPTIONS request.
  final pulumi.Input<double?>? maxAgeInSeconds,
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
        pulumi.decodeString,
      ),
      allowedMethods: pulumi.decodeOptionalInput(
        map['allowedMethods'],
        pulumi.decodeString,
      ),
      allowedOrigins: pulumi.decodeInput(
        map['allowedOrigins'],
        pulumi.decodeString,
      ),
      exposedHeaders: pulumi.decodeOptionalInput(
        map['exposedHeaders'],
        pulumi.decodeString,
      ),
      maxAgeInSeconds: pulumi.decodeOptionalInput(
        map['maxAgeInSeconds'],
        pulumi.decodeNumber,
      ),
    );
  }
}
