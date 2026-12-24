// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'opt_in_resource_data_table_with_columns_column_wildcard.dart';

class const OptInResourceDataTableWithColumns({
  /// Identifier for the Data Catalog. By default, it is the account ID of the caller.
  final pulumi.Input<String?>? catalogId,

  /// List of column names for the table. At least one of ColumnNames or ColumnWildcard is required.
  final pulumi.Input<List<String>?>? columnNames,

  /// Wildcard specified by a ColumnWildcard object. At least one of ColumnNames or ColumnWildcard is required. See `columnWildcard` Block for more details.
  final pulumi.Input<OptInResourceDataTableWithColumnsColumnWildcard?>?
  columnWildcard,

  /// Name of the database for the table. Unique to a Data Catalog. A database is a set of associated table definitions organized into a logical group. You can Grant and Revoke database privileges to a principal.
  required final pulumi.Input<String> databaseName,

  /// Name of the table.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'columnNames': ?columnNames,
      'columnWildcard':
          ?pulumi.Input.mapOptionalInputValue<
            OptInResourceDataTableWithColumnsColumnWildcard,
            Map<String, dynamic>
          >(columnWildcard, (value) => value.toMap()),
      'databaseName': databaseName,
      'name': name,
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
      columnWildcard: pulumi.decodeOptionalObjectInput(
        map['columnWildcard'],
        OptInResourceDataTableWithColumnsColumnWildcard.fromMap,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
