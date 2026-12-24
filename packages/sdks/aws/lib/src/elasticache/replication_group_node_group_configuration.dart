// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicationGroupNodeGroupConfiguration({
  /// ID for the node group. Redis (cluster mode disabled) replication groups don't have node group IDs, so this value is ignored. For Redis (cluster mode enabled) replication groups, the node group ID is a 1 to 4 character alphanumeric string.
  final pulumi.Input<String?>? nodeGroupId,

  /// Availability zone for the primary node.
  final pulumi.Input<String?>? primaryAvailabilityZone,

  /// ARN of the Outpost for the primary node.
  final pulumi.Input<String?>? primaryOutpostArn,

  /// List of availability zones for the replica nodes.
  final pulumi.Input<List<String>?>? replicaAvailabilityZones,

  /// Number of replica nodes in this node group. Default AWS limit is 5. Higher values may be available with a quota increase.
  final pulumi.Input<int?>? replicaCount,

  /// List of ARNs of the Outposts for the replica nodes.
  final pulumi.Input<List<String>?>? replicaOutpostArns,

  /// Keyspace for this node group. Format is `start-end` (e.g., `0-5460`). For Redis (cluster mode disabled) replication groups, this value is ignored.
  final pulumi.Input<String?>? slots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeGroupId': ?nodeGroupId,
      'primaryAvailabilityZone': ?primaryAvailabilityZone,
      'primaryOutpostArn': ?primaryOutpostArn,
      'replicaAvailabilityZones': ?replicaAvailabilityZones,
      'replicaCount': ?replicaCount,
      'replicaOutpostArns': ?replicaOutpostArns,
      'slots': ?slots,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeGroupId: pulumi.decodeOptionalInput(
        map['nodeGroupId'],
        pulumi.decodeString,
      ),
      primaryAvailabilityZone: pulumi.decodeOptionalInput(
        map['primaryAvailabilityZone'],
        pulumi.decodeString,
      ),
      primaryOutpostArn: pulumi.decodeOptionalInput(
        map['primaryOutpostArn'],
        pulumi.decodeString,
      ),
      replicaAvailabilityZones: pulumi.decodeOptionalInput(
        map['replicaAvailabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      replicaOutpostArns: pulumi.decodeOptionalInput(
        map['replicaOutpostArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      slots: pulumi.decodeOptionalInput(map['slots'], pulumi.decodeString),
    );
  }
}
