// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_protection_cluster_properties_response.dart';

/// Result data returned by getReplicationProtectionCluster.
class const GetReplicationProtectionClusterResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The protection cluster Id.
  final String? id,

  /// The name of the protection cluster.
  final String? name,

  /// The custom data.
  final ReplicationProtectionClusterPropertiesResponse? properties,

  /// The Type of the object.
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
        ReplicationProtectionClusterPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
