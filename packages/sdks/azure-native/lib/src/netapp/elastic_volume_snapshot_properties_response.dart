// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Elastic Volume Snapshot Properties
class const ElasticVolumeSnapshotPropertiesResponse({
  /// Snapshot Policy ResourceId
  final pulumi.Input<String?>? snapshotPolicyResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'snapshotPolicyResourceId': ?snapshotPolicyResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snapshotPolicyResourceId: pulumi.decodeOptionalInput(
        map['snapshotPolicyResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
