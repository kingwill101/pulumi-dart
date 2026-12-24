// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_sql_server_source_config_include_objects_schema_table_column.dart';

class const StreamSourceConfigSqlServerSourceConfigIncludeObjectsSchemaTable({
  /// Spanner columns in the table. When unspecified as part of include/exclude objects, includes/excludes everything.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      StreamSourceConfigSqlServerSourceConfigIncludeObjectsSchemaTableColumn
    >?
  >?
  columns,

  /// Table name.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamSourceConfigSqlServerSourceConfigIncludeObjectsSchemaTableColumn
            >,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigSqlServerSourceConfigIncludeObjectsSchemaTableColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigSqlServerSourceConfigIncludeObjectsSchemaTableColumn
              .fromMap,
        ),
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
