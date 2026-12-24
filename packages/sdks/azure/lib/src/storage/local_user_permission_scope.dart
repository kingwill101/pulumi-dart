// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_user_permission_scope_permissions.dart';

class const LocalUserPermissionScope({
  /// A `permissions` block as defined below.
  required final pulumi.Input<LocalUserPermissionScopePermissions> permissions,

  /// The container name (when `service` is set to `blob`) or the file share name (when `service` is set to `file`), used by the Storage Account Local User.
  required final pulumi.Input<String> resourceName,

  /// The storage service used by this Storage Account Local User. Possible values are `blob` and `file`.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissions':
          pulumi.Input.mapInputValue<
            LocalUserPermissionScopePermissions,
            Map<String, dynamic>
          >(permissions, (value) => value.toMap()),
      'resourceName': resourceName,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissions: pulumi.decodeObjectInput(
        map['permissions'],
        LocalUserPermissionScopePermissions.fromMap,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
