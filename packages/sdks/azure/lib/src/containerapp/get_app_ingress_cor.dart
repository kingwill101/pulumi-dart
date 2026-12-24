// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppIngressCor({
  /// Whether user credentials are allowed in the cross-origin request.
  required final pulumi.Input<bool> allowCredentialsEnabled,

  /// The list of request headers that are permitted in the actual request.
  required final pulumi.Input<List<String>> allowedHeaders,

  /// The list of HTTP methods are allowed when accessing the resource in a cross-origin request.
  required final pulumi.Input<List<String>> allowedMethods,

  /// The list of origins that are allowed to make cross-origin calls.
  required final pulumi.Input<List<String>> allowedOrigins,

  /// The list of headers exposed to the browser in the response to a cross-origin request.
  required final pulumi.Input<List<String>> exposedHeaders,

  /// The number of seconds that the browser can cache the results of a preflight request.
  required final pulumi.Input<int> maxAgeInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCredentialsEnabled': allowCredentialsEnabled,
      'allowedHeaders': allowedHeaders,
      'allowedMethods': allowedMethods,
      'allowedOrigins': allowedOrigins,
      'exposedHeaders': exposedHeaders,
      'maxAgeInSeconds': maxAgeInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCredentialsEnabled: pulumi.decodeInput(
        map['allowCredentialsEnabled'],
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
