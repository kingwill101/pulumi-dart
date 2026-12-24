// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PermissionScopeResponse({
  /// The permissions for the local user. Possible values include: Read (r), Write (w), Delete (d), List (l), Create (c), Modify Ownership (o), and Modify Permissions (p).
  required final pulumi.Input<String> permissions,

  /// The name of resource, normally the container name or the file share name, used by the local user.
  required final pulumi.Input<String> resourceName,

  /// The service used by the local user, e.g. blob, file.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissions': permissions,
      'resourceName': resourceName,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissions: pulumi.decodeInput(map['permissions'], pulumi.decodeString),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
