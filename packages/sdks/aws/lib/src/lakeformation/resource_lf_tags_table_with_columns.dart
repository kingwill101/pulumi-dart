// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceLfTagsTableWithColumns({
  /// Identifier for the Data Catalog. By default, it is the account ID of the caller.
  final pulumi.Input<String?>? catalogId,

  /// Set of column names for the table.
  final pulumi.Input<List<String>?>? columnNames,

  /// Name of the database for the table with columns resource. Unique to the Data Catalog.
  required final pulumi.Input<String> databaseName,

  /// Set of column names for the table to exclude. If `excludedColumnNames` is included, `wildcard` must be set to `true` to avoid the provider reporting a difference.
  final pulumi.Input<List<String>?>? excludedColumnNames,

  /// Name of the table resource.
  required final pulumi.Input<String> name,

  /// Whether to use a column wildcard. If `excludedColumnNames` is included, `wildcard` must be set to `true` to avoid the provider reporting a difference.
  ///
  /// The following arguments are optional:
  final pulumi.Input<bool?>? wildcard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'columnNames': ?columnNames,
      'databaseName': databaseName,
      'excludedColumnNames': ?excludedColumnNames,
      'name': name,
      'wildcard': ?wildcard,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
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
