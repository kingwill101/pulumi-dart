// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrganizationRole.
class const GetOrganizationRoleResult({
  /// The current deleted state of the role. This field is read only. It will be ignored in calls to CreateRole and UpdateRole.
  final bool? deleted,

  /// Optional. A human-readable description for the role.
  final String? description,

  /// Used to perform a consistent read-modify-write.
  final String? etag,

  /// The names of the permissions this role grants when bound in an IAM policy.
  final List<String>? includedPermissions,

  /// The name of the role. When `Role` is used in `CreateRole`, the role name must not be set. When `Role` is used in output and other input such as `UpdateRole`, the role name is the complete path. For example, `roles/logging.viewer` for predefined roles, `organizations/{ORGANIZATION_ID}/roles/my-role` for organization-level custom roles, and `projects/{PROJECT_ID}/roles/my-role` for project-level custom roles.
  final String? name,

  /// The current launch stage of the role. If the `ALPHA` launch stage has been selected for a role, the `stage` field will not be included in the returned definition for the role.
  final String? stage,

  /// Optional. A human-readable title for the role. Typically this is limited to 100 UTF-8 bytes.
  final String? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleted': ?deleted,
      'description': ?description,
      'etag': ?etag,
      'includedPermissions': ?includedPermissions,
      'name': ?name,
      'stage': ?stage,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleted: pulumi.decodeOptional(map['deleted'], pulumi.decodeBool),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      includedPermissions: pulumi.decodeOptional(
        map['includedPermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      stage: pulumi.decodeOptional(map['stage'], pulumi.decodeString),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
    );
  }
}
