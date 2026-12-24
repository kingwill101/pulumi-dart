// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_schema.dart';

/// PostgreSQL database structure.
class const PostgresqlRdbms({
  /// PostgreSQL schemas in the database server.
  final pulumi.Input<List<PostgresqlSchema>?>? postgresqlSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresqlSchemas':
          ?pulumi.Input.mapOptionalInputValue<
            List<PostgresqlSchema>,
            List<Map<String, dynamic>>
          >(
            postgresqlSchemas,
            (value) =>
                pulumi.Input.encodeList<PostgresqlSchema, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postgresqlSchemas: pulumi.decodeOptionalInput(
        map['postgresqlSchemas'],
        (value) => pulumi.decodeObjectList(value, PostgresqlSchema.fromMap),
      ),
    );
  }
}
