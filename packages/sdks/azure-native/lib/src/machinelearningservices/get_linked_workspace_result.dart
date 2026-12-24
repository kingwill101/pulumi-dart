// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_workspace_props_response.dart';

/// Result data returned by getLinkedWorkspace.
class const GetLinkedWorkspaceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// ResourceId of the link of the linked workspace.
  final String? id,

  /// Friendly name of the linked workspace.
  final String? name,

  /// LinkedWorkspace specific properties.
  final LinkedWorkspacePropsResponse? properties,

  /// Resource type of linked workspace.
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
        LinkedWorkspacePropsResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
