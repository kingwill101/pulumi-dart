// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVolumeGroupSapHanaVolumeDataProtectionSnapshotPolicy({
  /// Resource ID of the snapshot policy to apply to the volume.
  required final pulumi.Input<String> snapshotPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'snapshotPolicyId': snapshotPolicyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snapshotPolicyId: pulumi.decodeInput(
        map['snapshotPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
