// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketCorsConfigurationV2CorsRule({
  /// Set of Headers that are specified in the `Access-Control-Request-Headers` header.
  final pulumi.Input<List<String>?>? allowedHeaders,

  /// Set of HTTP methods that you allow the origin to execute. Valid values are `GET`, `PUT`, `HEAD`, `POST`, and `DELETE`.
  required final pulumi.Input<List<String>> allowedMethods,

  /// Set of origins you want customers to be able to access the bucket from.
  required final pulumi.Input<List<String>> allowedOrigins,

  /// Set of headers in the response that you want customers to be able to access from their applications (for example, from a JavaScript `XMLHttpRequest` object).
  final pulumi.Input<List<String>?>? exposeHeaders,

  /// Unique identifier for the rule. The value cannot be longer than 255 characters.
  final pulumi.Input<String?>? id,

  /// Time in seconds that your browser is to cache the preflight response for the specified resource.
  final pulumi.Input<int?>? maxAgeSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedHeaders': ?allowedHeaders,
      'allowedMethods': allowedMethods,
      'allowedOrigins': allowedOrigins,
      'exposeHeaders': ?exposeHeaders,
      'id': ?id,
      'maxAgeSeconds': ?maxAgeSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedHeaders: pulumi.decodeOptionalInput(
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
      exposeHeaders: pulumi.decodeOptionalInput(
        map['exposeHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      maxAgeSeconds: pulumi.decodeOptionalInput(
        map['maxAgeSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
