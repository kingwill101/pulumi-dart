// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgre_sql_connection_info_response.dart';

/// Input for the task that gets the list of tables for a provided list of PostgreSQL databases.
class const GetUserTablesPostgreSqlTaskInputResponse({
  /// Information for connecting to PostgreSQL source
  required final pulumi.Input<PostgreSqlConnectionInfoResponse> connectionInfo,

  /// List of PostgreSQL databases for which to collect tables
  required final pulumi.Input<List<String>> selectedDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionInfo':
          pulumi.Input.mapInputValue<
            PostgreSqlConnectionInfoResponse,
            Map<String, dynamic>
          >(connectionInfo, (value) => value.toMap()),
      'selectedDatabases': selectedDatabases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionInfo: pulumi.decodeObjectInput(
        map['connectionInfo'],
        PostgreSqlConnectionInfoResponse.fromMap,
      ),
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
