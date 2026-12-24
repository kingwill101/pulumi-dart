// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResponseHeadersPolicySecurityHeadersConfigContentSecurityPolicy({
  /// The policy directives and their values that CloudFront includes as values for the `Content-Security-Policy` HTTP response header.
  required final pulumi.Input<String> contentSecurityPolicy,

  /// Whether CloudFront overrides the `Content-Security-Policy` HTTP response header received from the origin with the one specified in this response headers policy.
  required final pulumi.Input<bool> override,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentSecurityPolicy': contentSecurityPolicy,
      'override': override,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentSecurityPolicy: pulumi.decodeInput(
        map['contentSecurityPolicy'],
        pulumi.decodeString,
      ),
      override: pulumi.decodeInput(map['override'], pulumi.decodeBool),
    );
  }
}
