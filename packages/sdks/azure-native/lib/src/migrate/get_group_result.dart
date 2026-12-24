// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_properties_response.dart';

/// Result data returned by getGroup.
class const GetGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// For optimistic concurrency control.
  final String? eTag,

  /// Path reference to this group. /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Migrate/assessmentProjects/{projectName}/groups/{groupName}
  final String? id,

  /// Name of the group.
  final String? name,

  /// Properties of the group.
  final GroupPropertiesResponse? properties,

  /// Type of the object = [Microsoft.Migrate/assessmentProjects/groups].
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'eTag': ?eTag,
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
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        GroupPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
