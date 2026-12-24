// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApplicationGroup.
class const GetApplicationGroupResult({
  /// The description of the Application Group.
  final String? description,

  /// The friendly name of the Application Group.
  final String? friendlyName,

  /// The Virtual Desktop Host Pool ID the Application Group is associated to.
  final String? hostPoolId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Application Group exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the Application Group.
  final Map<String, String>? tags,

  /// The type of Application Group (`RemoteApp` or `Desktop`).
  final String? type,

  /// The Virtual Desktop Workspace ID the Application Group is associated to.
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'friendlyName': ?friendlyName,
      'hostPoolId': ?hostPoolId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'type': ?type,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostPoolId: pulumi.decodeOptional(map['hostPoolId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
