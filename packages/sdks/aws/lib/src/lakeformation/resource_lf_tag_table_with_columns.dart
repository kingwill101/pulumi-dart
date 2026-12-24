// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_lf_tag_table_with_columns_column_wildcard.dart';

class const ResourceLfTagTableWithColumns({
  /// Identifier for the Data Catalog. By default, it is the account ID of the caller.
  final pulumi.Input<String?>? catalogId,

  /// Set of column names for the table.
  final pulumi.Input<List<String>?>? columnNames,

  /// Option to add column wildcard. See Column Wildcard for more details.
  final pulumi.Input<ResourceLfTagTableWithColumnsColumnWildcard?>?
  columnWildcard,

  /// Name of the database for the table with columns resource. Unique to the Data Catalog.
  required final pulumi.Input<String> databaseName,

  /// Name of the table resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'columnNames': ?columnNames,
      'columnWildcard':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceLfTagTableWithColumnsColumnWildcard,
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
        ResourceLfTagTableWithColumnsColumnWildcard.fromMap,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
