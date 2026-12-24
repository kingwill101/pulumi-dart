// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApiCorsConfiguration({
  /// Whether credentials are included in the CORS request.
  required final pulumi.Input<bool> allowCredentials,

  /// Set of allowed HTTP headers.
  required final pulumi.Input<List<String>> allowHeaders,

  /// Set of allowed HTTP methods.
  required final pulumi.Input<List<String>> allowMethods,

  /// Set of allowed origins.
  required final pulumi.Input<List<String>> allowOrigins,

  /// Set of exposed HTTP headers.
  required final pulumi.Input<List<String>> exposeHeaders,

  /// Number of seconds that the browser should cache preflight request results.
  required final pulumi.Input<int> maxAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCredentials': allowCredentials,
      'allowHeaders': allowHeaders,
      'allowMethods': allowMethods,
      'allowOrigins': allowOrigins,
      'exposeHeaders': exposeHeaders,
      'maxAge': maxAge,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCredentials: pulumi.decodeInput(
        map['allowCredentials'],
        pulumi.decodeBool,
      ),
      allowHeaders: pulumi.decodeInput(
        map['allowHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowMethods: pulumi.decodeInput(
        map['allowMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowOrigins: pulumi.decodeInput(
        map['allowOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exposeHeaders: pulumi.decodeInput(
        map['exposeHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxAge: pulumi.decodeInput(map['maxAge'], pulumi.decodeInt),
    );
  }
}
