// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_testable_permissions_permission.dart';

/// Result data returned by getTestablePermissions.
class const GetTestablePermissionsResult({
  /// The the support level of this permission for custom roles.
  final String? customSupportLevel,
  final String? fullResourceName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of permissions matching the provided input. Structure is defined below.
  final List<GetTestablePermissionsPermission>? permissions,
  final List<String>? stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSupportLevel': ?customSupportLevel,
      'fullResourceName': ?fullResourceName,
      'id': ?id,
      'permissions': ?switch (permissions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTestablePermissionsPermission,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'stages': ?stages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSupportLevel: pulumi.decodeOptional(
        map['customSupportLevel'],
        pulumi.decodeString,
      ),
      fullResourceName: pulumi.decodeOptional(
        map['fullResourceName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTestablePermissionsPermission.fromMap,
        ),
      ),
      stages: pulumi.decodeOptional(
        map['stages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
