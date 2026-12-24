// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResponseHeadersPolicySecurityHeadersConfigXssProtection({
  /// Whether CloudFront includes the mode=block directive in the X-XSS-Protection header.
  required final pulumi.Input<bool> modeBlock,

  /// Whether CloudFront overrides the X-XSS-Protection HTTP response header received from the origin with the one specified in this response headers policy.
  required final pulumi.Input<bool> override,

  /// Boolean value that determines the value of the X-XSS-Protection HTTP response header. When this setting is true, the value of the X-XSS-Protection header is 1. When this setting is false, the value of the X-XSS-Protection header is 0.
  required final pulumi.Input<bool> protection,

  /// Whether CloudFront sets a reporting URI in the X-XSS-Protection header.
  required final pulumi.Input<String> reportUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modeBlock': modeBlock,
      'override': override,
      'protection': protection,
      'reportUri': reportUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modeBlock: pulumi.decodeInput(map['modeBlock'], pulumi.decodeBool),
      override: pulumi.decodeInput(map['override'], pulumi.decodeBool),
      protection: pulumi.decodeInput(map['protection'], pulumi.decodeBool),
      reportUri: pulumi.decodeInput(map['reportUri'], pulumi.decodeString),
    );
  }
}
