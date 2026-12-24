// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cross-Origin-Resource-Sharing policy
class const CorsPolicyResponse({
  /// Specifies whether the resource allows credentials
  final pulumi.Input<bool?>? allowCredentials,

  /// Specifies the content for the access-control-allow-headers header
  final pulumi.Input<List<String>?>? allowedHeaders,

  /// Specifies the content for the access-control-allow-methods header
  final pulumi.Input<List<String>?>? allowedMethods,

  /// Specifies the content for the access-control-allow-origins header
  required final pulumi.Input<List<String>> allowedOrigins,

  /// Specifies the content for the access-control-expose-headers header
  final pulumi.Input<List<String>?>? exposeHeaders,

  /// Specifies the content for the access-control-max-age header
  final pulumi.Input<int?>? maxAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCredentials': ?allowCredentials,
      'allowedHeaders': ?allowedHeaders,
      'allowedMethods': ?allowedMethods,
      'allowedOrigins': allowedOrigins,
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
      exposeHeaders: pulumi.decodeOptionalInput(
        map['exposeHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxAge: pulumi.decodeOptionalInput(map['maxAge'], pulumi.decodeInt),
    );
  }
}
