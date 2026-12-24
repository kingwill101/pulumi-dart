// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_postgresql_source_config_include_objects_postgresql_schema_postgresql_table.dart';

class const StreamSourceConfigPostgresqlSourceConfigIncludeObjectsPostgresqlSchema({
  /// Tables in the schema.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      StreamSourceConfigPostgresqlSourceConfigIncludeObjectsPostgresqlSchemaPostgresqlTable
    >?
  >?
  postgresqlTables,

  /// Database name.
  required final pulumi.Input<String> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresqlTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamSourceConfigPostgresqlSourceConfigIncludeObjectsPostgresqlSchemaPostgresqlTable
            >,
            List<Map<String, dynamic>>
          >(
            postgresqlTables,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigPostgresqlSourceConfigIncludeObjectsPostgresqlSchemaPostgresqlTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schema': schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postgresqlTables: pulumi.decodeOptionalInput(
        map['postgresqlTables'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigPostgresqlSourceConfigIncludeObjectsPostgresqlSchemaPostgresqlTable
              .fromMap,
        ),
      ),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
    );
  }
}
