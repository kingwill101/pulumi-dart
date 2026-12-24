// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_center_resource_properties.dart';

/// {@template pulumi_cosmosdb_cassandra_data_center_args_doc}
/// The set of arguments for CassandraDataCenter.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_cassandra_data_center_args_doc}
class const CassandraDataCenterArgs({
  /// Managed Cassandra cluster name.
  required final pulumi.Input<String> clusterName,

  /// Data center name in a managed Cassandra cluster.
  final pulumi.Input<String?>? dataCenterName,

  /// Properties of a managed Cassandra data center.
  final pulumi.Input<DataCenterResourceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'dataCenterName': ?dataCenterName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DataCenterResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      dataCenterName: pulumi.decodeOptionalInput(
        map['dataCenterName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DataCenterResourceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
