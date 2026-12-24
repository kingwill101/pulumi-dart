// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSnapshotClusterConfiguration({
  /// Description for the cluster.
  required final pulumi.Input<String> description,

  /// Engine that will run on cluster nodes.
  required final pulumi.Input<String> engine,

  /// Version number of the engine used by the cluster.
  required final pulumi.Input<String> engineVersion,

  /// Weekly time range during which maintenance on the cluster is performed.
  required final pulumi.Input<String> maintenanceWindow,

  /// Name of the snapshot.
  required final pulumi.Input<String> name,

  /// Compute and memory capacity of the nodes in the cluster.
  required final pulumi.Input<String> nodeType,

  /// Number of shards in the cluster.
  required final pulumi.Input<int> numShards,

  /// Name of the parameter group associated with the cluster.
  required final pulumi.Input<String> parameterGroupName,

  /// Port number on which the cluster accepts connections.
  required final pulumi.Input<int> port,

  /// Number of days for which MemoryDB retains automatic snapshots before deleting them.
  required final pulumi.Input<int> snapshotRetentionLimit,

  /// Daily time range (in UTC) during which MemoryDB begins taking a daily snapshot of the shard.
  required final pulumi.Input<String> snapshotWindow,

  /// Name of the subnet group used by the cluster.
  required final pulumi.Input<String> subnetGroupName,

  /// ARN of the SNS topic to which cluster notifications are sent.
  required final pulumi.Input<String> topicArn,

  /// VPC in which the cluster exists.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'engine': engine,
      'engineVersion': engineVersion,
      'maintenanceWindow': maintenanceWindow,
      'name': name,
      'nodeType': nodeType,
      'numShards': numShards,
      'parameterGroupName': parameterGroupName,
      'port': port,
      'snapshotRetentionLimit': snapshotRetentionLimit,
      'snapshotWindow': snapshotWindow,
      'subnetGroupName': subnetGroupName,
      'topicArn': topicArn,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeInput(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
      numShards: pulumi.decodeInput(map['numShards'], pulumi.decodeInt),
      parameterGroupName: pulumi.decodeInput(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      snapshotRetentionLimit: pulumi.decodeInput(
        map['snapshotRetentionLimit'],
        pulumi.decodeInt,
      ),
      snapshotWindow: pulumi.decodeInput(
        map['snapshotWindow'],
        pulumi.decodeString,
      ),
      subnetGroupName: pulumi.decodeInput(
        map['subnetGroupName'],
        pulumi.decodeString,
      ),
      topicArn: pulumi.decodeInput(map['topicArn'], pulumi.decodeString),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
