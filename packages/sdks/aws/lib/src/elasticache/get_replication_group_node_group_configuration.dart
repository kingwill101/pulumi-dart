// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReplicationGroupNodeGroupConfiguration({
  /// ID of the node group.
  required final pulumi.Input<String> nodeGroupId,

  /// Availability Zone for the primary node.
  required final pulumi.Input<String> primaryAvailabilityZone,

  /// Outpost ARN of the primary node.
  required final pulumi.Input<String> primaryOutpostArn,

  /// List of Availability Zones for the replica nodes.
  required final pulumi.Input<List<String>> replicaAvailabilityZones,

  /// Number of replica nodes in this node group.
  required final pulumi.Input<int> replicaCount,

  /// List of outpost ARNs for the replica nodes.
  required final pulumi.Input<List<String>> replicaOutpostArns,

  /// Keyspace for this node group (shard).
  required final pulumi.Input<String> slots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeGroupId': nodeGroupId,
      'primaryAvailabilityZone': primaryAvailabilityZone,
      'primaryOutpostArn': primaryOutpostArn,
      'replicaAvailabilityZones': replicaAvailabilityZones,
      'replicaCount': replicaCount,
      'replicaOutpostArns': replicaOutpostArns,
      'slots': slots,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeGroupId: pulumi.decodeInput(map['nodeGroupId'], pulumi.decodeString),
      primaryAvailabilityZone: pulumi.decodeInput(
        map['primaryAvailabilityZone'],
        pulumi.decodeString,
      ),
      primaryOutpostArn: pulumi.decodeInput(
        map['primaryOutpostArn'],
        pulumi.decodeString,
      ),
      replicaAvailabilityZones: pulumi.decodeInput(
        map['replicaAvailabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replicaCount: pulumi.decodeInput(map['replicaCount'], pulumi.decodeInt),
      replicaOutpostArns: pulumi.decodeInput(
        map['replicaOutpostArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      slots: pulumi.decodeInput(map['slots'], pulumi.decodeString),
    );
  }
}
