// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OptInResourceDataDataCellsFilter({
  /// Database in the Glue Data Catalog.
  final pulumi.Input<String?>? databaseName,

  /// Name of the data cells filter.
  final pulumi.Input<String?>? name,

  /// ID of the catalog to which the table belongs.
  final pulumi.Input<String?>? tableCatalogId,

  /// Name of the table.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': ?databaseName,
      'name': ?name,
      'tableCatalogId': ?tableCatalogId,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tableCatalogId: pulumi.decodeOptionalInput(
        map['tableCatalogId'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
