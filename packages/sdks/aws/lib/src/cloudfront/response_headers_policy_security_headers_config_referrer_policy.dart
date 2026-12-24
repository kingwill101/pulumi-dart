// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResponseHeadersPolicySecurityHeadersConfigReferrerPolicy({
  /// Whether CloudFront overrides the `Referrer-Policy` HTTP response header received from the origin with the one specified in this response headers policy.
  required final pulumi.Input<bool> override,

  /// The value of the `Referrer-Policy` HTTP response header. Valid Values: `no-referrer` | `no-referrer-when-downgrade` | `origin` | `origin-when-cross-origin` | `same-origin` | `strict-origin` | `strict-origin-when-cross-origin` | `unsafe-url`
  required final pulumi.Input<String> referrerPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'override': override,
      'referrerPolicy': referrerPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      override: pulumi.decodeInput(map['override'], pulumi.decodeBool),
      referrerPolicy: pulumi.decodeInput(
        map['referrerPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
