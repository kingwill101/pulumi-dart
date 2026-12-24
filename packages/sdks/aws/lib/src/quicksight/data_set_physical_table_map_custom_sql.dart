// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_physical_table_map_custom_sql_column.dart';

class const DataSetPhysicalTableMapCustomSql({
  /// Column schema from the SQL query result set. See `physical_table_map.custom_sql.columns` Block below.
  final pulumi.Input<List<DataSetPhysicalTableMapCustomSqlColumn>?>? columns,

  /// ARN of the data source.
  required final pulumi.Input<String> dataSourceArn,

  /// Display name for the SQL query result.
  required final pulumi.Input<String> name,

  /// SQL query.
  required final pulumi.Input<String> sqlQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataSetPhysicalTableMapCustomSqlColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetPhysicalTableMapCustomSqlColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataSourceArn': dataSourceArn,
      'name': name,
      'sqlQuery': sqlQuery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          DataSetPhysicalTableMapCustomSqlColumn.fromMap,
        ),
      ),
      dataSourceArn: pulumi.decodeInput(
        map['dataSourceArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sqlQuery: pulumi.decodeInput(map['sqlQuery'], pulumi.decodeString),
    );
  }
}
