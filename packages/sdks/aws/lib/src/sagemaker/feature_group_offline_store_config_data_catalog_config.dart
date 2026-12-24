// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureGroupOfflineStoreConfigDataCatalogConfig({
  /// The name of the Glue table catalog.
  final pulumi.Input<String?>? catalog,

  /// The name of the Glue table database.
  final pulumi.Input<String?>? database,

  /// The name of the Glue table.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalog': ?catalog,
      'database': ?database,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalog: pulumi.decodeOptionalInput(map['catalog'], pulumi.decodeString),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
