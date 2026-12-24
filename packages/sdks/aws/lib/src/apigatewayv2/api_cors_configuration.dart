// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiCorsConfiguration({
  /// Whether credentials are included in the CORS request.
  final pulumi.Input<bool?>? allowCredentials,

  /// Set of allowed HTTP headers.
  final pulumi.Input<List<String>?>? allowHeaders,

  /// Set of allowed HTTP methods.
  final pulumi.Input<List<String>?>? allowMethods,

  /// Set of allowed origins.
  final pulumi.Input<List<String>?>? allowOrigins,

  /// Set of exposed HTTP headers.
  final pulumi.Input<List<String>?>? exposeHeaders,

  /// Number of seconds that the browser should cache preflight request results.
  final pulumi.Input<int?>? maxAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCredentials': ?allowCredentials,
      'allowHeaders': ?allowHeaders,
      'allowMethods': ?allowMethods,
      'allowOrigins': ?allowOrigins,
      'exposeHeaders': ?exposeHeaders,
      'maxAge': ?maxAge,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCredentials: pulumi.decodeOptionalInput(
        map['allowCredentials'],
        pulumi.decodeBool,
      ),
      allowHeaders: pulumi.decodeOptionalInput(
        map['allowHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowMethods: pulumi.decodeOptionalInput(
        map['allowMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowOrigins: pulumi.decodeOptionalInput(
        map['allowOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exposeHeaders: pulumi.decodeOptionalInput(
        map['exposeHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxAge: pulumi.decodeOptionalInput(map['maxAge'], pulumi.decodeInt),
    );
  }
}
