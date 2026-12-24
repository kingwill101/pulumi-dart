// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultCorsHeaders({
  /// Allows all HTTP request headers.
  required final pulumi.Input<bool> allowAllHeaders,

  /// Allows all HTTP request methods.
  required final pulumi.Input<bool> allowAllMethods,

  /// Allows all origins.
  required final pulumi.Input<bool> allowAllOrigins,

  /// When set to `true`, includes credentials (cookies, authorization headers, or TLS client certificates) with requests.
  required final pulumi.Input<bool> allowCredentials,

  /// Allowed HTTP request headers.
  required final pulumi.Input<List<String>> allowedHeaders,

  /// Allowed HTTP request methods.
  required final pulumi.Input<List<String>> allowedMethods,

  /// Allowed origins.
  required final pulumi.Input<List<String>> allowedOrigins,

  /// The maximum number of seconds the results of a preflight request can be cached.
  required final pulumi.Input<double> maxAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAllHeaders': allowAllHeaders,
      'allowAllMethods': allowAllMethods,
      'allowAllOrigins': allowAllOrigins,
      'allowCredentials': allowCredentials,
      'allowedHeaders': allowedHeaders,
      'allowedMethods': allowedMethods,
      'allowedOrigins': allowedOrigins,
      'maxAge': maxAge,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAllHeaders: pulumi.decodeInput(
        map['allowAllHeaders'],
        pulumi.decodeBool,
      ),
      allowAllMethods: pulumi.decodeInput(
        map['allowAllMethods'],
        pulumi.decodeBool,
      ),
      allowAllOrigins: pulumi.decodeInput(
        map['allowAllOrigins'],
        pulumi.decodeBool,
      ),
      allowCredentials: pulumi.decodeInput(
        map['allowCredentials'],
        pulumi.decodeBool,
      ),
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
      maxAge: pulumi.decodeInput(map['maxAge'], pulumi.decodeNumber),
    );
  }
}
