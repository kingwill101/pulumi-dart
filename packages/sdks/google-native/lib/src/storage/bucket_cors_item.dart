// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketCorsItem({
  /// The value, in seconds, to return in the  Access-Control-Max-Age header used in preflight responses.
  final pulumi.Input<int?>? maxAgeSeconds,

  /// The list of HTTP methods on which to include CORS response headers, (GET, OPTIONS, POST, etc) Note: "*" is permitted in the list of methods, and means "any method".
  final pulumi.Input<List<String>?>? method,

  /// The list of Origins eligible to receive CORS response headers. Note: "*" is permitted in the list of origins, and means "any Origin".
  final pulumi.Input<List<String>?>? origin,

  /// The list of HTTP headers other than the simple response headers to give permission for the user-agent to share across domains.
  final pulumi.Input<List<String>?>? responseHeader,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxAgeSeconds': ?maxAgeSeconds,
      'method': ?method,
      'origin': ?origin,
      'responseHeader': ?responseHeader,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxAgeSeconds: pulumi.decodeOptionalInput(
        map['maxAgeSeconds'],
        pulumi.decodeInt,
      ),
      method: pulumi.decodeOptionalInput(
        map['method'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      origin: pulumi.decodeOptionalInput(
        map['origin'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responseHeader: pulumi.decodeOptionalInput(
        map['responseHeader'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
