// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGroup.
class const GetGroupResult({
  final String? apiManagementName,

  /// The description of this API Management Group.
  final String? description,

  /// The display name of this API Management Group.
  final String? displayName,

  /// The identifier of the external Group.
  final String? externalId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? resourceGroupName,

  /// The type of this API Management Group, such as `custom` or `external`.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': ?apiManagementName,
      'description': ?description,
      'displayName': ?displayName,
      'externalId': ?externalId,
      'id': ?id,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeOptional(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptional(map['externalId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
