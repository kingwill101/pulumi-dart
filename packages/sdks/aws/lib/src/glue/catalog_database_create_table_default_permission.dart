// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_database_create_table_default_permission_principal.dart';

class const CatalogDatabaseCreateTableDefaultPermission({
  /// Permissions that are granted to the principal.
  final pulumi.Input<List<String>?>? permissions,

  /// Principal who is granted permissions.. See `principal` Block below.
  final pulumi.Input<CatalogDatabaseCreateTableDefaultPermissionPrincipal?>?
  principal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissions': ?permissions,
      'principal':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogDatabaseCreateTableDefaultPermissionPrincipal,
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
        CatalogDatabaseCreateTableDefaultPermissionPrincipal.fromMap,
      ),
    );
  }
}
