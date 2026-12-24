// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies a CORS rule for the Blob service.
class const CorsRuleResponse({
  /// Required if CorsRule element is present. A list of headers allowed to be part of the cross-origin request.
  required final pulumi.Input<List<String>> allowedHeaders,

  /// Required if CorsRule element is present. A list of HTTP methods that are allowed to be executed by the origin.
  required final pulumi.Input<List<String>> allowedMethods,

  /// Required if CorsRule element is present. A list of origin domains that will be allowed via CORS, or "*" to allow all domains
  required final pulumi.Input<List<String>> allowedOrigins,

  /// Required if CorsRule element is present. A list of response headers to expose to CORS clients.
  required final pulumi.Input<List<String>> exposedHeaders,

  /// Required if CorsRule element is present. The number of seconds that the client/browser should cache a preflight response.
  required final pulumi.Input<int> maxAgeInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedHeaders': allowedHeaders,
      'allowedMethods': allowedMethods,
      'allowedOrigins': allowedOrigins,
      'exposedHeaders': exposedHeaders,
      'maxAgeInSeconds': maxAgeInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedHeaders: pulumi.decodeInput(
        map['allowedHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedMethods: pulumi.decodeInput(
        map['allowedMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedOrigins: pulumi.decodeInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exposedHeaders: pulumi.decodeInput(
        map['exposedHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxAgeInSeconds: pulumi.decodeInput(
        map['maxAgeInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
