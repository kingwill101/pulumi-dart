// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Volume Snapshot Properties
class const VolumeSnapshotPropertiesResponse({
  /// Snapshot Policy ResourceId
  final pulumi.Input<String?>? snapshotPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'snapshotPolicyId': ?snapshotPolicyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snapshotPolicyId: pulumi.decodeOptionalInput(
        map['snapshotPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
