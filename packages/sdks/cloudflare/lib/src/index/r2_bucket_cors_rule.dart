// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_bucket_cors_rule_allowed.dart';

class const R2BucketCorsRule({
  /// Object specifying allowed origins, methods and headers for this CORS rule.
  required final pulumi.Input<R2BucketCorsRuleAllowed> allowed,

  /// Specifies the headers that can be exposed back, and accessed by, the JavaScript making the cross-origin request. If you need to access headers beyond the safelisted response headers, such as Content-Encoding or cf-cache-status, you must specify it here.
  final pulumi.Input<List<String>?>? exposeHeaders,

  /// Identifier for this rule.
  final pulumi.Input<String?>? id,

  /// Specifies the amount of time (in seconds) browsers are allowed to cache CORS preflight responses. Browsers may limit this to 2 hours or less, even if the maximum value (86400) is specified.
  final pulumi.Input<double?>? maxAgeSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowed':
          pulumi.Input.mapInputValue<
            R2BucketCorsRuleAllowed,
            Map<String, dynamic>
          >(allowed, (value) => value.toMap()),
      'exposeHeaders': ?exposeHeaders,
      'id': ?id,
      'maxAgeSeconds': ?maxAgeSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowed: pulumi.decodeObjectInput(
        map['allowed'],
        R2BucketCorsRuleAllowed.fromMap,
      ),
      exposeHeaders: pulumi.decodeOptionalInput(
        map['exposeHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      maxAgeSeconds: pulumi.decodeOptionalInput(
        map['maxAgeSeconds'],
        pulumi.decodeNumber,
      ),
    );
  }
}
