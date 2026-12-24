// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_build_environment_scoped_permissions_args_doc}
/// Arguments for buildEnvironmentScopedPermissions.
/// {@endtemplate}
/// {@macro pulumi_index_build_environment_scoped_permissions_args_doc}
class const BuildEnvironmentScopedPermissionsArgs({
  /// The target environment's UUID. Use the `environmentId` output of an `Environment` resource or the `getEnvironment` data source.
  required final pulumi.Input<String> environmentId,

  /// The set of `environment:*` scopes to grant on the target environment (e.g. `environment:read`, `environment:open`, `environment:update`). Discover valid scope names via the `getOrganizationRoleScopes` data source.
  required final pulumi.Input<List<String>> permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': environmentId,
      'permissions': permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
