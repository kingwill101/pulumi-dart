// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpacesBucketCorsRule({
  /// A list of headers that will be included in the CORS preflight request's `Access-Control-Request-Headers`. A header may contain one wildcard (e.g. `x-amz-*`).
  final pulumi.Input<List<String>?>? allowedHeaders,

  /// A list of HTTP methods (e.g. `GET`) which are allowed from the specified origin.
  required final pulumi.Input<List<String>> allowedMethods,

  /// A list of hosts from which requests using the specified methods are allowed. A host may contain one wildcard (e.g. http://*.example.com).
  required final pulumi.Input<List<String>> allowedOrigins,

  /// The time in seconds that browser can cache the response for a preflight request.
  final pulumi.Input<int?>? maxAgeSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedHeaders': ?allowedHeaders,
      'allowedMethods': allowedMethods,
      'allowedOrigins': allowedOrigins,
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
      maxAgeSeconds: pulumi.decodeOptionalInput(
        map['maxAgeSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
