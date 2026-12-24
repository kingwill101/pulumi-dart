// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_column_response.dart';

/// PostgreSQL table.
class const PostgresqlTableResponse({
  /// PostgreSQL columns in the schema. When unspecified as part of include/exclude objects, includes/excludes everything.
  required final pulumi.Input<List<PostgresqlColumnResponse>> postgresqlColumns,

  /// Table name.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresqlColumns':
          pulumi.Input.mapInputValue<
            List<PostgresqlColumnResponse>,
            List<Map<String, dynamic>>
          >(
            postgresqlColumns,
            (value) =>
                pulumi.Input.encodeList<
                  PostgresqlColumnResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postgresqlColumns: pulumi.decodeInput(
        map['postgresqlColumns'],
        (value) =>
            pulumi.decodeObjectList(value, PostgresqlColumnResponse.fromMap),
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
