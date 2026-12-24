// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccessPackageCatalogRoleAssignment resources.
class const AccessPackageCatalogRoleAssignmentState({
  /// The ID of the Catalog this role assignment will be scoped to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? catalogId,

  /// The object ID of the principal for you want to create a role assignment. Supported object types are Users, Groups or Service Principals. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? principalObjectId,

  /// The object ID of the catalog role you want to assign. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'principalObjectId': ?principalObjectId,
      'roleId': ?roleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      principalObjectId: pulumi.decodeOptionalInput(
        map['principalObjectId'],
        pulumi.decodeString,
      ),
      roleId: pulumi.decodeOptionalInput(map['roleId'], pulumi.decodeString),
    );
  }
}
