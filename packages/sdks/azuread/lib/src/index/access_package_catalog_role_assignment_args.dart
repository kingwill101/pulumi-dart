// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_access_package_catalog_role_assignment_access_package_catalog_role_assignment_args_doc}
/// The set of arguments for AccessPackageCatalogRoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_index_access_package_catalog_role_assignment_access_package_catalog_role_assignment_args_doc}
class const AccessPackageCatalogRoleAssignmentArgs({
  /// The ID of the Catalog this role assignment will be scoped to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> catalogId,

  /// The object ID of the principal for you want to create a role assignment. Supported object types are Users, Groups or Service Principals. Changing this forces a new resource to be created.
  required final pulumi.Input<String> principalObjectId,

  /// The object ID of the catalog role you want to assign. Changing this forces a new resource to be created.
  required final pulumi.Input<String> roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'principalObjectId': principalObjectId,
      'roleId': roleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      principalObjectId: pulumi.decodeInput(
        map['principalObjectId'],
        pulumi.decodeString,
      ),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
    );
  }
}
