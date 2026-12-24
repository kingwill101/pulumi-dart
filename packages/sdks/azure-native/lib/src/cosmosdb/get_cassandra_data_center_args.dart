// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_cassandra_data_center_args_doc}
/// Arguments for getCassandraDataCenter.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_cassandra_data_center_args_doc}
class const GetCassandraDataCenterArgs({
  /// Managed Cassandra cluster name.
  required final pulumi.Input<String> clusterName,

  /// Data center name in a managed Cassandra cluster.
  required final pulumi.Input<String> dataCenterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'dataCenterName': dataCenterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      dataCenterName: pulumi.decodeInput(
        map['dataCenterName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
