// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_build_allow_permissions_args_doc}
/// Arguments for buildAllowPermissions.
/// {@endtemplate}
/// {@macro pulumi_index_build_allow_permissions_args_doc}
class const BuildAllowPermissionsArgs({
  /// The set of scopes to grant globally (e.g. `stack:read`, `environment:open`, `organization:billingManager`). Discover valid scope names via the `getOrganizationRoleScopes` data source.
  required final pulumi.Input<List<String>> permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'permissions': permissions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
