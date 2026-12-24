// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_server_instance_telemetry_column_response.dart';

/// Result data returned by getSqlServerInstanceTelemetry.
class const GetSqlServerInstanceTelemetryResult({
  /// The columns of the result telemetry table for the SQL Server instance.
  final List<SqlServerInstanceTelemetryColumnResponse>? columns,

  /// The link to the next section of rows of the telemetry response for the SQL Server instance. Null if no more sections are available.
  final String? nextLink,

  /// A list of rows from the result telemetry table for the SQL Server instance.
  final List<List<String>>? rows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': ?switch (columns) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SqlServerInstanceTelemetryColumnResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nextLink': ?nextLink,
      'rows': ?rows,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptional(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          SqlServerInstanceTelemetryColumnResponse.fromMap,
        ),
      ),
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      rows: pulumi.decodeOptional(
        map['rows'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
