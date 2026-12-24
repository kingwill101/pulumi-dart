// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustGatewayPolicyRuleSettingsUntrustedCert({
  /// Defines the action performed when an untrusted certificate seen. The default action an error with HTTP code 526.
  /// Available values: "passThrough", "block", "error".
  final pulumi.Input<String?>? action,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
    );
  }
}
