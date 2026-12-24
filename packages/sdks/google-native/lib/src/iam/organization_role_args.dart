// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_role_stage.dart';

/// {@template pulumi_iam_v1_organization_role_args_doc}
/// The set of arguments for OrganizationRole.
/// {@endtemplate}
/// {@macro pulumi_iam_v1_organization_role_args_doc}
class const OrganizationRoleArgs({
  /// The current deleted state of the role. This field is read only. It will be ignored in calls to CreateRole and UpdateRole.
  final pulumi.Input<bool?>? deleted,

  /// Optional. A human-readable description for the role.
  final pulumi.Input<String?>? description,

  /// Used to perform a consistent read-modify-write.
  final pulumi.Input<String?>? etag,

  /// The names of the permissions this role grants when bound in an IAM policy.
  final pulumi.Input<List<String>?>? includedPermissions,

  /// The name of the role. When `Role` is used in `CreateRole`, the role name must not be set. When `Role` is used in output and other input such as `UpdateRole`, the role name is the complete path. For example, `roles/logging.viewer` for predefined roles, `organizations/{ORGANIZATION_ID}/roles/my-role` for organization-level custom roles, and `projects/{PROJECT_ID}/roles/my-role` for project-level custom roles.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// The role ID to use for this role. A role ID may contain alphanumeric characters, underscores (`_`), and periods (`.`). It must contain a minimum of 3 characters and a maximum of 64 characters.
  final pulumi.Input<String?>? roleId,

  /// The current launch stage of the role. If the `ALPHA` launch stage has been selected for a role, the `stage` field will not be included in the returned definition for the role.
  final pulumi.Input<OrganizationRoleStage?>? stage,

  /// Optional. A human-readable title for the role. Typically this is limited to 100 UTF-8 bytes.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleted': ?deleted,
      'description': ?description,
      'etag': ?etag,
      'includedPermissions': ?includedPermissions,
      'name': ?name,
      'organizationId': organizationId,
      'roleId': ?roleId,
      'stage':
          ?pulumi.Input.mapOptionalInputValue<OrganizationRoleStage, String>(
            stage,
            (value) => value.wireValue,
          ),
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleted: pulumi.decodeOptionalInput(map['deleted'], pulumi.decodeBool),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      includedPermissions: pulumi.decodeOptionalInput(
        map['includedPermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      roleId: pulumi.decodeOptionalInput(map['roleId'], pulumi.decodeString),
      stage: pulumi.decodeEnumOptionalInput(
        map['stage'],
        OrganizationRoleStage.fromValue,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
