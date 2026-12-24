// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_protected_item_properties_response.dart';

/// Result data returned by getReplicationProtectedItem.
class const GetReplicationProtectedItemResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource Id
  final String? id,

  /// Resource Location
  final String? location,

  /// Resource Name
  final String? name,

  /// The custom data.
  final ReplicationProtectedItemPropertiesResponse? properties,

  /// Resource Type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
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
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        ReplicationProtectedItemPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
