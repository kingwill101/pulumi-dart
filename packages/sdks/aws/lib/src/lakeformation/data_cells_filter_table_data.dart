// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_cells_filter_table_data_column_wildcard.dart';
import 'data_cells_filter_table_data_row_filter.dart';

class const DataCellsFilterTableData({
  /// A list of column names and/or nested column attributes.
  final pulumi.Input<List<String>?>? columnNames,

  /// A wildcard with exclusions. See Column Wildcard below for details.
  final pulumi.Input<DataCellsFilterTableDataColumnWildcard?>? columnWildcard,

  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The name of the data cells filter.
  required final pulumi.Input<String> name,

  /// A PartiQL predicate. See Row Filter below for details.
  required final pulumi.Input<DataCellsFilterTableDataRowFilter> rowFilter,

  /// The ID of the Data Catalog.
  required final pulumi.Input<String> tableCatalogId,

  /// The name of the table.
  required final pulumi.Input<String> tableName,

  /// ID of the data cells filter version.
  final pulumi.Input<String?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnNames': ?columnNames,
      'columnWildcard':
          ?pulumi.Input.mapOptionalInputValue<
            DataCellsFilterTableDataColumnWildcard,
            Map<String, dynamic>
          >(columnWildcard, (value) => value.toMap()),
      'databaseName': databaseName,
      'name': name,
      'rowFilter':
          pulumi.Input.mapInputValue<
            DataCellsFilterTableDataRowFilter,
            Map<String, dynamic>
          >(rowFilter, (value) => value.toMap()),
      'tableCatalogId': tableCatalogId,
      'tableName': tableName,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnNames: pulumi.decodeOptionalInput(
        map['columnNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      columnWildcard: pulumi.decodeOptionalObjectInput(
        map['columnWildcard'],
        DataCellsFilterTableDataColumnWildcard.fromMap,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rowFilter: pulumi.decodeObjectInput(
        map['rowFilter'],
        DataCellsFilterTableDataRowFilter.fromMap,
      ),
      tableCatalogId: pulumi.decodeInput(
        map['tableCatalogId'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
    );
  }
}
