// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_table_response.dart';

/// PostgreSQL schema.
class const PostgresqlSchemaResponse({
  /// Tables in the schema.
  required final pulumi.Input<List<PostgresqlTableResponse>> postgresqlTables,

  /// Schema name.
  required final pulumi.Input<String> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresqlTables':
          pulumi.Input.mapInputValue<
            List<PostgresqlTableResponse>,
            List<Map<String, dynamic>>
          >(
            postgresqlTables,
            (value) =>
                pulumi.Input.encodeList<
                  PostgresqlTableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schema': schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postgresqlTables: pulumi.decodeInput(
        map['postgresqlTables'],
        (value) =>
            pulumi.decodeObjectList(value, PostgresqlTableResponse.fromMap),
      ),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
    );
  }
}
