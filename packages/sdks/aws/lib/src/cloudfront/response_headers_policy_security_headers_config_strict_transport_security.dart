// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResponseHeadersPolicySecurityHeadersConfigStrictTransportSecurity({
  /// A number that CloudFront uses as the value for the `max-age` directive in the `Strict-Transport-Security` HTTP response header.
  required final pulumi.Input<int> accessControlMaxAgeSec,

  /// Whether CloudFront includes the `includeSubDomains` directive in the `Strict-Transport-Security` HTTP response header.
  final pulumi.Input<bool?>? includeSubdomains,

  /// Whether CloudFront overrides the `Strict-Transport-Security` HTTP response header received from the origin with the one specified in this response headers policy.
  required final pulumi.Input<bool> override,

  /// Whether CloudFront includes the `preload` directive in the `Strict-Transport-Security` HTTP response header.
  final pulumi.Input<bool?>? preload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControlMaxAgeSec': accessControlMaxAgeSec,
      'includeSubdomains': ?includeSubdomains,
      'override': override,
      'preload': ?preload,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControlMaxAgeSec: pulumi.decodeInput(
        map['accessControlMaxAgeSec'],
        pulumi.decodeInt,
      ),
      includeSubdomains: pulumi.decodeOptionalInput(
        map['includeSubdomains'],
        pulumi.decodeBool,
      ),
      override: pulumi.decodeInput(map['override'], pulumi.decodeBool),
      preload: pulumi.decodeOptionalInput(map['preload'], pulumi.decodeBool),
    );
  }
}
