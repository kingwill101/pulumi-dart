// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_center_resource_response_properties.dart';

/// Result data returned by getCassandraDataCenter.
class const GetCassandraDataCenterResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The unique resource identifier of the database account.
  final String? id,

  /// The name of the database account.
  final String? name,

  /// Properties of a managed Cassandra data center.
  final DataCenterResourceResponseProperties? properties,

  /// The type of Azure resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        DataCenterResourceResponseProperties.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
