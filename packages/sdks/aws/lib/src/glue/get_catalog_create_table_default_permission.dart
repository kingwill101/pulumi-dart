// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_catalog_create_table_default_permission_principal.dart';

class const GetCatalogCreateTableDefaultPermission({
  /// Permissions that are granted to the principal.
  required final pulumi.Input<List<String>> permissions,

  /// Principal who is granted permissions. See `principal` Block below.
  required final pulumi.Input<
    List<GetCatalogCreateTableDefaultPermissionPrincipal>
  >
  principals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissions': permissions,
      'principals':
          pulumi.Input.mapInputValue<
            List<GetCatalogCreateTableDefaultPermissionPrincipal>,
            List<Map<String, dynamic>>
          >(
            principals,
            (value) =>
                pulumi.Input.encodeList<
                  GetCatalogCreateTableDefaultPermissionPrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principals: pulumi.decodeInput(
        map['principals'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogCreateTableDefaultPermissionPrincipal.fromMap,
        ),
      ),
    );
  }
}
