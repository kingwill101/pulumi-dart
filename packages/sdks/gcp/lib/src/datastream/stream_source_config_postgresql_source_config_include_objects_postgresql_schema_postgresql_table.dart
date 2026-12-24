// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_postgresql_source_config_include_objects_postgresql_schema_postgresql_table_postgresql_column.dart';

class const StreamSourceConfigPostgresqlSourceConfigIncludeObjectsPostgresqlSchemaPostgresqlTable({
  /// PostgreSQL columns in the schema. When unspecified as part of include/exclude objects, includes/excludes everything.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      StreamSourceConfigPostgresqlSourceConfigIncludeObjectsPostgresqlSchemaPostgresqlTablePostgresqlColumn
    >?
  >?
  postgresqlColumns,

  /// Table name.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresqlColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamSourceConfigPostgresqlSourceConfigIncludeObjectsPostgresqlSchemaPostgresqlTablePostgresqlColumn
            >,
            List<Map<String, dynamic>>
          >(
            postgresqlColumns,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigPostgresqlSourceConfigIncludeObjectsPostgresqlSchemaPostgresqlTablePostgresqlColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postgresqlColumns: pulumi.decodeOptionalInput(
        map['postgresqlColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigPostgresqlSourceConfigIncludeObjectsPostgresqlSchemaPostgresqlTablePostgresqlColumn
              .fromMap,
        ),
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
