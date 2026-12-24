// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionUrlCors({
  /// Whether to allow cookies or other credentials in requests to the function URL.
  final pulumi.Input<bool?>? allowCredentials,

  /// HTTP headers that origins can include in requests to the function URL.
  final pulumi.Input<List<String>?>? allowHeaders,

  /// HTTP methods that are allowed when calling the function URL.
  final pulumi.Input<List<String>?>? allowMethods,

  /// Origins that can access the function URL.
  final pulumi.Input<List<String>?>? allowOrigins,

  /// HTTP headers in your function response that you want to expose to origins that call the function URL.
  final pulumi.Input<List<String>?>? exposeHeaders,

  /// Maximum amount of time, in seconds, that web browsers can cache results of a preflight request. Maximum value is `86400`.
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
