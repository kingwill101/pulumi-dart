// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayPoliciesResultRuleSettingsForward({
  /// Specify the public Worker ID of the target Worker.
  required final pulumi.Input<String> workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'workerId': workerId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workerId: pulumi.decodeInput(map['workerId'], pulumi.decodeString),
    );
  }
}
