// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_schema_response.dart';

/// PostgreSQL database structure.
class const PostgresqlRdbmsResponse({
  /// PostgreSQL schemas in the database server.
  required final pulumi.Input<List<PostgresqlSchemaResponse>> postgresqlSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresqlSchemas':
          pulumi.Input.mapInputValue<
            List<PostgresqlSchemaResponse>,
            List<Map<String, dynamic>>
          >(
            postgresqlSchemas,
            (value) =>
                pulumi.Input.encodeList<
                  PostgresqlSchemaResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postgresqlSchemas: pulumi.decodeInput(
        map['postgresqlSchemas'],
        (value) =>
            pulumi.decodeObjectList(value, PostgresqlSchemaResponse.fromMap),
      ),
    );
  }
}
