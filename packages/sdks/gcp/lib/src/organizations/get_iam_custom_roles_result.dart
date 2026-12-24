// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_iam_custom_roles_role.dart';

/// Result data returned by getIamCustomRoles.
class const GetIamCustomRolesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? orgId,

  /// A list of all retrieved custom roles roles. Structure is defined below.
  final List<GetIamCustomRolesRole>? roles,
  final bool? showDeleted,
  final String? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'orgId': ?orgId,
      'roles': ?switch (roles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetIamCustomRolesRole, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'showDeleted': ?showDeleted,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      orgId: pulumi.decodeOptional(map['orgId'], pulumi.decodeString),
      roles: pulumi.decodeOptional(
        map['roles'],
        (value) =>
            pulumi.decodeObjectList(value, GetIamCustomRolesRole.fromMap),
      ),
      showDeleted: pulumi.decodeOptional(map['showDeleted'], pulumi.decodeBool),
      view: pulumi.decodeOptional(map['view'], pulumi.decodeString),
    );
  }
}
