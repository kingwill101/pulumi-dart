// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGroupRoleManagementPolicy.
class const GetGroupRoleManagementPolicyResult({
  /// (String) The description of this policy.
  final String? description,

  /// (String) The display name of this policy.
  final String? displayName,
  final String? groupId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'groupId': ?groupId,
      'id': ?id,
      'roleId': ?roleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptional(map['groupId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      roleId: pulumi.decodeOptional(map['roleId'], pulumi.decodeString),
    );
  }
}
