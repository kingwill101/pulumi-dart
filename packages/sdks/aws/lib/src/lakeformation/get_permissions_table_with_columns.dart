// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPermissionsTableWithColumns({
  /// Identifier for the Data Catalog. By default, it is the account ID of the caller.
  required final pulumi.Input<String> catalogId,

  /// Set of column names for the table. At least one of `columnNames` or `excludedColumnNames` is required.
  final pulumi.Input<List<String>?>? columnNames,

  /// Name of the database for the table with columns resource. Unique to the Data Catalog.
  required final pulumi.Input<String> databaseName,

  /// Set of column names for the table to exclude. At least one of `columnNames` or `excludedColumnNames` is required.
  final pulumi.Input<List<String>?>? excludedColumnNames,

  /// Name of the table resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> name,

  /// Whether to use a wildcard representing every table under a database. At least one of `name` or `wildcard` is required. Defaults to `false`.
  final pulumi.Input<bool?>? wildcard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'columnNames': ?columnNames,
      'databaseName': databaseName,
      'excludedColumnNames': ?excludedColumnNames,
      'name': name,
      'wildcard': ?wildcard,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      columnNames: pulumi.decodeOptionalInput(
        map['columnNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      excludedColumnNames: pulumi.decodeOptionalInput(
        map['excludedColumnNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      wildcard: pulumi.decodeOptionalInput(map['wildcard'], pulumi.decodeBool),
    );
  }
}
