// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayPoliciesResultRuleSettingsCheckSession({
  /// Sets the required session freshness threshold. The API returns a normalized version of this value.
  required final pulumi.Input<String> duration,

  /// Enable session enforcement.
  required final pulumi.Input<bool> enforce,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'duration': duration, 'enforce': enforce};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      enforce: pulumi.decodeInput(map['enforce'], pulumi.decodeBool),
    );
  }
}
