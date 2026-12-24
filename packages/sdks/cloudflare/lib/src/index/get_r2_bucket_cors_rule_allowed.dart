// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetR2BucketCorsRuleAllowed({
  /// Specifies the value for the Access-Control-Allow-Headers header R2 sets when requesting objects in this bucket from a browser. Cross-origin requests that include custom headers (e.g. x-user-id) should specify these headers as AllowedHeaders.
  required final pulumi.Input<List<String>> headers,

  /// Specifies the value for the Access-Control-Allow-Methods header R2 sets when requesting objects in a bucket from a browser.
  required final pulumi.Input<List<String>> methods,

  /// Specifies the value for the Access-Control-Allow-Origin header R2 sets when requesting objects in a bucket from a browser.
  required final pulumi.Input<List<String>> origins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers': headers,
      'methods': methods,
      'origins': origins,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      methods: pulumi.decodeInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      origins: pulumi.decodeInput(
        map['origins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
