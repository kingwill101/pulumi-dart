// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// StatefulSetPersistentVolumeClaimRetentionPolicy describes the policy used for PVCs created from the StatefulSet VolumeClaimTemplates.
class const StatefulSetPersistentVolumeClaimRetentionPolicyPatch({
  /// WhenDeleted specifies what happens to PVCs created from StatefulSet VolumeClaimTemplates when the StatefulSet is deleted. The default policy of `Retain` causes PVCs to not be affected by StatefulSet deletion. The `Delete` policy causes those PVCs to be deleted.
  final pulumi.Input<String?>? whenDeleted,

  /// WhenScaled specifies what happens to PVCs created from StatefulSet VolumeClaimTemplates when the StatefulSet is scaled down. The default policy of `Retain` causes PVCs to not be affected by a scaledown. The `Delete` policy causes the associated PVCs for any excess pods above the replica count to be deleted.
  final pulumi.Input<String?>? whenScaled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'whenDeleted': ?whenDeleted,
      'whenScaled': ?whenScaled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      whenDeleted: pulumi.decodeOptionalInput(
        map['whenDeleted'],
        pulumi.decodeString,
      ),
      whenScaled: pulumi.decodeOptionalInput(
        map['whenScaled'],
        pulumi.decodeString,
      ),
    );
  }
}
