// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by buildStackScopedPermissions.
class const BuildStackScopedPermissionsResult({
  /// A `PermissionDescriptorCondition` tree gating a `PermissionDescriptorAllow` on the named stack, ready to assign to `OrganizationRole.permissions`.
  final Map<String, dynamic>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'permissions': ?permissions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}
