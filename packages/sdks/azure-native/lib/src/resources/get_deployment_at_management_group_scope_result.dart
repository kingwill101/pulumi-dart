// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_properties_extended_response.dart';

/// Result data returned by getDeploymentAtManagementGroupScope.
class const GetDeploymentAtManagementGroupScopeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The ID of the deployment.
  final String? id,

  /// the location of the deployment.
  final String? location,

  /// The name of the deployment.
  final String? name,

  /// Deployment properties.
  final DeploymentPropertiesExtendedResponse? properties,

  /// Deployment tags
  final Map<String, String>? tags,

  /// The type of the deployment.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        DeploymentPropertiesExtendedResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
