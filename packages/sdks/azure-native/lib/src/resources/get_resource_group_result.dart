// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_group_properties_response.dart';

/// Result data returned by getResourceGroup.
class const GetResourceGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The ID of the resource group.
  final String? id,

  /// The location of the resource group. It cannot be changed after the resource group has been created. It must be one of the supported Azure locations.
  final String? location,

  /// The ID of the resource that manages this resource group.
  final String? managedBy,

  /// The name of the resource group.
  final String? name,

  /// The resource group properties.
  final ResourceGroupPropertiesResponse? properties,

  /// The tags attached to the resource group.
  final Map<String, String>? tags,

  /// The type of the resource group.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'managedBy': ?managedBy,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'tags': ?tags,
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
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        ResourceGroupPropertiesResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
