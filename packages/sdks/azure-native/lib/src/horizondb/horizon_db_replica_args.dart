// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'horizon_db_replica_properties.dart';

/// {@template pulumi_horizondb_horizon_db_replica_args_doc}
/// The set of arguments for HorizonDbReplica.
/// {@endtemplate}
/// {@macro pulumi_horizondb_horizon_db_replica_args_doc}
class const HorizonDbReplicaArgs({
  /// The name of the HorizonDB cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the HorizonDB pool.
  required final pulumi.Input<String> poolName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<HorizonDbReplicaProperties?>? properties,

  /// The name of the HorizonDB replica.
  final pulumi.Input<String?>? replicaName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'poolName': poolName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            HorizonDbReplicaProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'replicaName': ?replicaName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        HorizonDbReplicaProperties.fromMap,
      ),
      replicaName: pulumi.decodeOptionalInput(
        map['replicaName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
