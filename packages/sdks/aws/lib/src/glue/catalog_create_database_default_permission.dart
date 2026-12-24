// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_create_database_default_permission_principal.dart';

class const CatalogCreateDatabaseDefaultPermission({
  /// Permissions that are granted to the principal. Valid values include `ALL`, `SELECT`, `ALTER`, `DROP`, `DELETE`, `INSERT`, `CREATE_DATABASE`, `CREATE_TABLE`, `DATA_LOCATION_ACCESS`.
  final pulumi.Input<List<String>?>? permissions,

  /// Principal who is granted permissions. See `principal` Block below.
  final pulumi.Input<CatalogCreateDatabaseDefaultPermissionPrincipal?>?
  principal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissions': ?permissions,
      'principal':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogCreateDatabaseDefaultPermissionPrincipal,
            Map<String, dynamic>
          >(principal, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principal: pulumi.decodeOptionalObjectInput(
        map['principal'],
        CatalogCreateDatabaseDefaultPermissionPrincipal.fromMap,
      ),
    );
  }
}
