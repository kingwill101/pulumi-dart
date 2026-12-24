// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustGatewayPolicyRuleSettingsCheckSession({
  /// Sets the required session freshness threshold. The API returns a normalized version of this value.
  final pulumi.Input<String?>? duration,

  /// Enable session enforcement.
  final pulumi.Input<bool?>? enforce,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'duration': ?duration, 'enforce': ?enforce};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      enforce: pulumi.decodeOptionalInput(map['enforce'], pulumi.decodeBool),
    );
  }
}
