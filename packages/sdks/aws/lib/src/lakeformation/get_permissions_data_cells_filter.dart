// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPermissionsDataCellsFilter({
  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The name of the data cells filter.
  required final pulumi.Input<String> name,

  /// The ID of the Data Catalog.
  required final pulumi.Input<String> tableCatalogId,

  /// The name of the table.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'name': name,
      'tableCatalogId': tableCatalogId,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tableCatalogId: pulumi.decodeInput(
        map['tableCatalogId'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
