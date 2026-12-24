// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_build_stack_scoped_permissions_args_doc}
/// Arguments for buildStackScopedPermissions.
/// {@endtemplate}
/// {@macro pulumi_index_build_stack_scoped_permissions_args_doc}
class const BuildStackScopedPermissionsArgs({
  /// The set of `stack:*` scopes to grant on the target stack (e.g. `stack:read`, `stack:edit`, `stack:admin`). Discover valid scope names via the `getOrganizationRoleScopes` data source.
  required final pulumi.Input<List<String>> permissions,

  /// The target stack's opaque Pulumi Cloud identifier (not the `organization/project/stack` triple).
  required final pulumi.Input<String> stackId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'permissions': permissions, 'stackId': stackId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      stackId: pulumi.decodeInput(map['stackId'], pulumi.decodeString),
    );
  }
}
