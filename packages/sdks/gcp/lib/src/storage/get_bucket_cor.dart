// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketCor({
  /// The value, in seconds, to return in the Access-Control-Max-Age header used in preflight responses.
  required final pulumi.Input<int> maxAgeSeconds,

  /// The list of HTTP methods on which to include CORS response headers, (GET, OPTIONS, POST, etc) Note: "*" is permitted in the list of methods, and means "any method".
  required final pulumi.Input<List<String>> methods,

  /// The list of Origins eligible to receive CORS response headers. Note: "*" is permitted in the list of origins, and means "any Origin".
  required final pulumi.Input<List<String>> origins,

  /// The list of HTTP headers other than the simple response headers to give permission for the user-agent to share across domains.
  required final pulumi.Input<List<String>> responseHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxAgeSeconds': maxAgeSeconds,
      'methods': methods,
      'origins': origins,
      'responseHeaders': responseHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxAgeSeconds: pulumi.decodeInput(map['maxAgeSeconds'], pulumi.decodeInt),
      methods: pulumi.decodeInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      origins: pulumi.decodeInput(
        map['origins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responseHeaders: pulumi.decodeInput(
        map['responseHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
