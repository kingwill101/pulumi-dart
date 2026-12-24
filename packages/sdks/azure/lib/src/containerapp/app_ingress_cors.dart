// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppIngressCors({
  /// Whether user credentials are allowed in the cross-origin request is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? allowCredentialsEnabled,

  /// Specifies the list of request headers that are permitted in the actual request.
  final pulumi.Input<List<String>?>? allowedHeaders,

  /// Specifies the list of HTTP methods are allowed when accessing the resource in a cross-origin request.
  final pulumi.Input<List<String>?>? allowedMethods,

  /// Specifies the list of origins that are allowed to make cross-origin calls.
  required final pulumi.Input<List<String>> allowedOrigins,

  /// Specifies the list of headers exposed to the browser in the response to a cross-origin request.
  final pulumi.Input<List<String>?>? exposedHeaders,

  /// Specifies the number of seconds that the browser can cache the results of a preflight request.
  final pulumi.Input<int?>? maxAgeInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCredentialsEnabled': ?allowCredentialsEnabled,
      'allowedHeaders': ?allowedHeaders,
      'allowedMethods': ?allowedMethods,
      'allowedOrigins': allowedOrigins,
      'exposedHeaders': ?exposedHeaders,
      'maxAgeInSeconds': ?maxAgeInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCredentialsEnabled: pulumi.decodeOptionalInput(
        map['allowCredentialsEnabled'],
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
      exposedHeaders: pulumi.decodeOptionalInput(
        map['exposedHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxAgeInSeconds: pulumi.decodeOptionalInput(
        map['maxAgeInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
