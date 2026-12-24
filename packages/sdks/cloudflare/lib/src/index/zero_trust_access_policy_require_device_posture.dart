// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessPolicyRequireDevicePosture({
  /// The ID of the account that owns the device posture integration.
  final pulumi.Input<String?>? accountId,

  /// The ID of a device posture integration.
  required final pulumi.Input<String> integrationUid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'integrationUid': integrationUid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      integrationUid: pulumi.decodeInput(
        map['integrationUid'],
        pulumi.decodeString,
      ),
    );
  }
}
