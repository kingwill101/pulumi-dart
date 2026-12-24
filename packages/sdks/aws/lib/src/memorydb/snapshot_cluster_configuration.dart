// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SnapshotClusterConfiguration({
  /// Description for the cluster.
  final pulumi.Input<String?>? description,

  /// Engine that will run on cluster nodes.
  final pulumi.Input<String?>? engine,

  /// Version number of the engine used by the cluster.
  final pulumi.Input<String?>? engineVersion,

  /// Weekly time range during which maintenance on the cluster is performed.
  final pulumi.Input<String?>? maintenanceWindow,

  /// Name of the snapshot. If omitted, the provider will assign a random, unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Compute and memory capacity of the nodes in the cluster.
  final pulumi.Input<String?>? nodeType,

  /// Number of shards in the cluster.
  final pulumi.Input<int?>? numShards,

  /// Name of the parameter group associated with the cluster.
  final pulumi.Input<String?>? parameterGroupName,

  /// Port number on which the cluster accepts connections.
  final pulumi.Input<int?>? port,

  /// Number of days for which MemoryDB retains automatic snapshots before deleting them.
  final pulumi.Input<int?>? snapshotRetentionLimit,

  /// Daily time range (in UTC) during which MemoryDB begins taking a daily snapshot of the shard.
  final pulumi.Input<String?>? snapshotWindow,

  /// Name of the subnet group used by the cluster.
  final pulumi.Input<String?>? subnetGroupName,

  /// ARN of the SNS topic to which cluster notifications are sent.
  final pulumi.Input<String?>? topicArn,

  /// VPC in which the cluster exists.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'maintenanceWindow': ?maintenanceWindow,
      'name': ?name,
      'nodeType': ?nodeType,
      'numShards': ?numShards,
      'parameterGroupName': ?parameterGroupName,
      'port': ?port,
      'snapshotRetentionLimit': ?snapshotRetentionLimit,
      'snapshotWindow': ?snapshotWindow,
      'subnetGroupName': ?subnetGroupName,
      'topicArn': ?topicArn,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalInput(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeType: pulumi.decodeOptionalInput(
        map['nodeType'],
        pulumi.decodeString,
      ),
      numShards: pulumi.decodeOptionalInput(map['numShards'], pulumi.decodeInt),
      parameterGroupName: pulumi.decodeOptionalInput(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      snapshotRetentionLimit: pulumi.decodeOptionalInput(
        map['snapshotRetentionLimit'],
        pulumi.decodeInt,
      ),
      snapshotWindow: pulumi.decodeOptionalInput(
        map['snapshotWindow'],
        pulumi.decodeString,
      ),
      subnetGroupName: pulumi.decodeOptionalInput(
        map['subnetGroupName'],
        pulumi.decodeString,
      ),
      topicArn: pulumi.decodeOptionalInput(
        map['topicArn'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
