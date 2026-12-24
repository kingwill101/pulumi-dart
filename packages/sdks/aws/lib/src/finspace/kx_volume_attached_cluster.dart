// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxVolumeAttachedCluster({
  /// Name of the KX cluster.
  required final pulumi.Input<String> clusterName,

  /// Status of the KX cluster.
  required final pulumi.Input<String> clusterStatus,

  /// Type of the KX cluster.
  required final pulumi.Input<String> clusterType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'clusterStatus': clusterStatus,
      'clusterType': clusterType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      clusterStatus: pulumi.decodeInput(
        map['clusterStatus'],
        pulumi.decodeString,
      ),
      clusterType: pulumi.decodeInput(map['clusterType'], pulumi.decodeString),
    );
  }
}
