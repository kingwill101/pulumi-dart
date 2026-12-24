// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_members_result_role_permissions.dart';

class const GetAccountMembersResultRole({
  /// Description of role's permissions.
  required final pulumi.Input<String> description,

  /// Role identifier tag.
  required final pulumi.Input<String> id,

  /// Role name.
  required final pulumi.Input<String> name,
  required final pulumi.Input<GetAccountMembersResultRolePermissions>
  permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'id': id,
      'name': name,
      'permissions':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultRolePermissions,
            Map<String, dynamic>
          >(permissions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeObjectInput(
        map['permissions'],
        GetAccountMembersResultRolePermissions.fromMap,
      ),
    );
  }
}
