// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyRequireDevicePosture({
  /// The ID of a device posture integration.
  required final pulumi.Input<String> integrationUid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'integrationUid': integrationUid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationUid: pulumi.decodeInput(
        map['integrationUid'],
        pulumi.decodeString,
      ),
    );
  }
}
