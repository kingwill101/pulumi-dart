// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DefinitionAuthorization({
  /// The set of role definition ids which define all the permissions that the principal id can assign.
  final pulumi.Input<List<String>?>? delegatedRoleDefinitionIds,

  /// The display name of the security group/service principal/user that would be assigned permissions to the projected subscription.
  final pulumi.Input<String?>? principalDisplayName,

  /// Principal ID of the security group/service principal/user that would be assigned permissions to the projected subscription.
  required final pulumi.Input<String> principalId,

  /// The role definition identifier. This role will define the permissions that are granted to the principal. This cannot be an `Owner` role.
  required final pulumi.Input<String> roleDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegatedRoleDefinitionIds': ?delegatedRoleDefinitionIds,
      'principalDisplayName': ?principalDisplayName,
      'principalId': principalId,
      'roleDefinitionId': roleDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegatedRoleDefinitionIds: pulumi.decodeOptionalInput(
        map['delegatedRoleDefinitionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principalDisplayName: pulumi.decodeOptionalInput(
        map['principalDisplayName'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
