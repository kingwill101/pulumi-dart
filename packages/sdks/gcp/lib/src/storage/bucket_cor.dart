// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketCor({
  /// The value, in seconds, to return in the [Access-Control-Max-Age header](https://www.w3.org/TR/cors/#access-control-max-age-response-header) used in preflight responses.
  final pulumi.Input<int?>? maxAgeSeconds,

  /// The list of HTTP methods on which to include CORS response headers, (GET, OPTIONS, POST, etc) Note: "*" is permitted in the list of methods, and means "any method".
  final pulumi.Input<List<String>?>? methods,

  /// The list of [Origins](https://tools.ietf.org/html/rfc6454) eligible to receive CORS response headers. Note: "*" is permitted in the list of origins, and means "any Origin".
  final pulumi.Input<List<String>?>? origins,

  /// The list of HTTP headers other than the [simple response headers](https://www.w3.org/TR/cors/#simple-response-header) to give permission for the user-agent to share across domains.
  final pulumi.Input<List<String>?>? responseHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxAgeSeconds': ?maxAgeSeconds,
      'methods': ?methods,
      'origins': ?origins,
      'responseHeaders': ?responseHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxAgeSeconds: pulumi.decodeOptionalInput(
        map['maxAgeSeconds'],
        pulumi.decodeInt,
      ),
      methods: pulumi.decodeOptionalInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      origins: pulumi.decodeOptionalInput(
        map['origins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responseHeaders: pulumi.decodeOptionalInput(
        map['responseHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
