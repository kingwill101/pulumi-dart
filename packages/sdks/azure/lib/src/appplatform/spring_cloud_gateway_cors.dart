// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudGatewayCors({
  /// Allowed headers in cross-site requests. The special value `*` allows actual requests to send any header.
  final pulumi.Input<List<String>?>? allowedHeaders,

  /// Allowed HTTP methods on cross-site requests. The special value `*` allows all methods. If not set, `GET` and `HEAD` are allowed by default. Possible values are `DELETE`, `GET`, `HEAD`, `MERGE`, `POST`, `OPTIONS` and `PUT`.
  final pulumi.Input<List<String>?>? allowedMethods,

  /// Allowed origin patterns to make cross-site requests.
  final pulumi.Input<List<String>?>? allowedOriginPatterns,

  /// Allowed origins to make cross-site requests. The special value `*` allows all domains.
  final pulumi.Input<List<String>?>? allowedOrigins,

  /// is user credentials are supported on cross-site requests?
  final pulumi.Input<bool?>? credentialsAllowed,

  /// HTTP response headers to expose for cross-site requests.
  final pulumi.Input<List<String>?>? exposedHeaders,

  /// How long, in seconds, the response from a pre-flight request can be cached by clients.
  final pulumi.Input<int?>? maxAgeSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedHeaders': ?allowedHeaders,
      'allowedMethods': ?allowedMethods,
      'allowedOriginPatterns': ?allowedOriginPatterns,
      'allowedOrigins': ?allowedOrigins,
      'credentialsAllowed': ?credentialsAllowed,
      'exposedHeaders': ?exposedHeaders,
      'maxAgeSeconds': ?maxAgeSeconds,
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
      allowedOriginPatterns: pulumi.decodeOptionalInput(
        map['allowedOriginPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedOrigins: pulumi.decodeOptionalInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      credentialsAllowed: pulumi.decodeOptionalInput(
        map['credentialsAllowed'],
        pulumi.decodeBool,
      ),
      exposedHeaders: pulumi.decodeOptionalInput(
        map['exposedHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxAgeSeconds: pulumi.decodeOptionalInput(
        map['maxAgeSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
