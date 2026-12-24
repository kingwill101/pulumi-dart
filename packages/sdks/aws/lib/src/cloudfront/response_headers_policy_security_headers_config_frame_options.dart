// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResponseHeadersPolicySecurityHeadersConfigFrameOptions({
  /// The value of the `X-Frame-Options` HTTP response header. Valid values: `DENY` | `SAMEORIGIN`
  required final pulumi.Input<String> frameOption,

  /// Whether CloudFront overrides the `X-Frame-Options` HTTP response header received from the origin with the one specified in this response headers policy.
  required final pulumi.Input<bool> override,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'frameOption': frameOption, 'override': override};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frameOption: pulumi.decodeInput(map['frameOption'], pulumi.decodeString),
      override: pulumi.decodeInput(map['override'], pulumi.decodeBool),
    );
  }
}
