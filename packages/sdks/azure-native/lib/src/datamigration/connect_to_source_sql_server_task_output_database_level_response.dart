// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_file_info_response.dart';

/// Database level output for the task that validates connection to SQL Server and also validates source server requirements
class const ConnectToSourceSqlServerTaskOutputDatabaseLevelResponse({
  /// SQL Server compatibility level of database
  required final pulumi.Input<String> compatibilityLevel,

  /// The list of database files
  required final pulumi.Input<List<DatabaseFileInfoResponse>> databaseFiles,

  /// State of the database
  required final pulumi.Input<String> databaseState,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Database name
  required final pulumi.Input<String> name,

  /// Type of result - database level or task level
  /// Expected value is 'DatabaseLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Size of the file in megabytes
  required final pulumi.Input<double> sizeMB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compatibilityLevel': compatibilityLevel,
      'databaseFiles':
          pulumi.Input.mapInputValue<
            List<DatabaseFileInfoResponse>,
            List<Map<String, dynamic>>
          >(
            databaseFiles,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseFileInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'databaseState': databaseState,
      'id': id,
      'name': name,
      'resultType': resultType,
      'sizeMB': sizeMB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compatibilityLevel: pulumi.decodeInput(
        map['compatibilityLevel'],
        pulumi.decodeString,
      ),
      databaseFiles: pulumi.decodeInput(
        map['databaseFiles'],
        (value) =>
            pulumi.decodeObjectList(value, DatabaseFileInfoResponse.fromMap),
      ),
      databaseState: pulumi.decodeInput(
        map['databaseState'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      sizeMB: pulumi.decodeInput(map['sizeMB'], pulumi.decodeNumber),
    );
  }
}
