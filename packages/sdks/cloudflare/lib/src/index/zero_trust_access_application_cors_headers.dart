// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessApplicationCorsHeaders({
  /// Allows all HTTP request headers.
  final pulumi.Input<bool?>? allowAllHeaders,

  /// Allows all HTTP request methods.
  final pulumi.Input<bool?>? allowAllMethods,

  /// Allows all origins.
  final pulumi.Input<bool?>? allowAllOrigins,

  /// When set to `true`, includes credentials (cookies, authorization headers, or TLS client certificates) with requests.
  final pulumi.Input<bool?>? allowCredentials,

  /// Allowed HTTP request headers.
  final pulumi.Input<List<String>?>? allowedHeaders,

  /// Allowed HTTP request methods.
  final pulumi.Input<List<String>?>? allowedMethods,

  /// Allowed origins.
  final pulumi.Input<List<String>?>? allowedOrigins,

  /// The maximum number of seconds the results of a preflight request can be cached.
  final pulumi.Input<double?>? maxAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAllHeaders': ?allowAllHeaders,
      'allowAllMethods': ?allowAllMethods,
      'allowAllOrigins': ?allowAllOrigins,
      'allowCredentials': ?allowCredentials,
      'allowedHeaders': ?allowedHeaders,
      'allowedMethods': ?allowedMethods,
      'allowedOrigins': ?allowedOrigins,
      'maxAge': ?maxAge,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAllHeaders: pulumi.decodeOptionalInput(
        map['allowAllHeaders'],
        pulumi.decodeBool,
      ),
      allowAllMethods: pulumi.decodeOptionalInput(
        map['allowAllMethods'],
        pulumi.decodeBool,
      ),
      allowAllOrigins: pulumi.decodeOptionalInput(
        map['allowAllOrigins'],
        pulumi.decodeBool,
      ),
      allowCredentials: pulumi.decodeOptionalInput(
        map['allowCredentials'],
        pulumi.decodeBool,
      ),
      allowedHeaders: pulumi.decodeOptionalInput(
        map['allowedHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedMethods: pulumi.decodeOptionalInput(
        map['allowedMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedOrigins: pulumi.decodeOptionalInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxAge: pulumi.decodeOptionalInput(map['maxAge'], pulumi.decodeNumber),
    );
  }
}
