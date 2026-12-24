// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterCrossClusterReplicationConfigMembershipSecondaryCluster({
  /// (Output)
  /// The full resource path of the secondary cluster in the format: projects/{project}/locations/{region}/clusters/{cluster-id}
  final pulumi.Input<String?>? cluster,

  /// (Output)
  /// The unique id of the secondary cluster.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cluster': ?cluster, 'uid': ?uid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeOptionalInput(map['cluster'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
