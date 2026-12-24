// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'my_sql_connection_info_response.dart';

/// Input for the task that collects user tables for the given list of databases
class const GetUserTablesMySqlTaskInputResponse({
  /// Connection information for SQL Server
  required final pulumi.Input<MySqlConnectionInfoResponse> connectionInfo,

  /// List of database names to collect tables for
  required final pulumi.Input<List<String>> selectedDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionInfo':
          pulumi.Input.mapInputValue<
            MySqlConnectionInfoResponse,
            Map<String, dynamic>
          >(connectionInfo, (value) => value.toMap()),
      'selectedDatabases': selectedDatabases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionInfo: pulumi.decodeObjectInput(
        map['connectionInfo'],
        MySqlConnectionInfoResponse.fromMap,
      ),
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
