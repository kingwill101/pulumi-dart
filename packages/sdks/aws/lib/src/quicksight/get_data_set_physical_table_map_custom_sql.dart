// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_physical_table_map_custom_sql_column.dart';

class const GetDataSetPhysicalTableMapCustomSql({
  required final pulumi.Input<List<GetDataSetPhysicalTableMapCustomSqlColumn>>
  columns,
  required final pulumi.Input<String> dataSourceArn,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> sqlQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          pulumi.Input.mapInputValue<
            List<GetDataSetPhysicalTableMapCustomSqlColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetPhysicalTableMapCustomSqlColumn,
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
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetPhysicalTableMapCustomSqlColumn.fromMap,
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
