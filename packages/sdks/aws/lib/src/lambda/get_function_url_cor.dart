// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionUrlCor({
  /// Whether credentials are included in the CORS request.
  required final pulumi.Input<bool> allowCredentials,

  /// List of headers that are specified in the Access-Control-Request-Headers header.
  required final pulumi.Input<List<String>> allowHeaders,

  /// List of HTTP methods that are allowed when calling the function URL.
  required final pulumi.Input<List<String>> allowMethods,

  /// List of origins that are allowed to make requests to the function URL.
  required final pulumi.Input<List<String>> allowOrigins,

  /// List of headers in the response that you want to expose to the origin that called the function URL.
  required final pulumi.Input<List<String>> exposeHeaders,

  /// Maximum amount of time, in seconds, that web browsers can cache results of a preflight request.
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
