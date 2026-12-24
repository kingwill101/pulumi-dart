// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_horizondb_get_horizon_db_replica_args_doc}
/// Arguments for getHorizonDbReplica.
/// {@endtemplate}
/// {@macro pulumi_horizondb_get_horizon_db_replica_args_doc}
class const GetHorizonDbReplicaArgs({
  /// The name of the HorizonDB cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the HorizonDB pool.
  required final pulumi.Input<String> poolName,

  /// The name of the HorizonDB replica.
  required final pulumi.Input<String> replicaName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'poolName': poolName,
      'replicaName': replicaName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      replicaName: pulumi.decodeInput(map['replicaName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
