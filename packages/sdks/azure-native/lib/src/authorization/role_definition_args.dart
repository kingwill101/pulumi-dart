// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permission.dart';

/// {@template pulumi_authorization_role_definition_args_doc}
/// The set of arguments for RoleDefinition.
/// {@endtemplate}
/// {@macro pulumi_authorization_role_definition_args_doc}
class const RoleDefinitionArgs({
  /// Role definition assignable scopes.
  final pulumi.Input<List<String>?>? assignableScopes,

  /// The role definition description.
  final pulumi.Input<String?>? description,

  /// Role definition permissions.
  final pulumi.Input<List<Permission>?>? permissions,

  /// The ID of the role definition.
  final pulumi.Input<String?>? roleDefinitionId,

  /// The role name.
  final pulumi.Input<String?>? roleName,

  /// The role type.
  final pulumi.Input<String?>? roleType,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignableScopes': ?assignableScopes,
      'description': ?description,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Permission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<Permission, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'roleDefinitionId': ?roleDefinitionId,
      'roleName': ?roleName,
      'roleType': ?roleType,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignableScopes: pulumi.decodeOptionalInput(
        map['assignableScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, Permission.fromMap),
      ),
      roleDefinitionId: pulumi.decodeOptionalInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
      roleType: pulumi.decodeOptionalInput(
        map['roleType'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
