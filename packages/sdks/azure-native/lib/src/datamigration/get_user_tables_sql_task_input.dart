// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_connection_info.dart';

/// Input for the task that collects user tables for the given list of databases
class const GetUserTablesSqlTaskInput({
  /// Connection information for SQL Server
  required final pulumi.Input<SqlConnectionInfo> connectionInfo,

  /// encrypted key for secure fields
  final pulumi.Input<String?>? encryptedKeyForSecureFields,

  /// List of database names to collect tables for
  required final pulumi.Input<List<String>> selectedDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionInfo':
          pulumi.Input.mapInputValue<SqlConnectionInfo, Map<String, dynamic>>(
            connectionInfo,
            (value) => value.toMap(),
          ),
      'encryptedKeyForSecureFields': ?encryptedKeyForSecureFields,
      'selectedDatabases': selectedDatabases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionInfo: pulumi.decodeObjectInput(
        map['connectionInfo'],
        SqlConnectionInfo.fromMap,
      ),
      encryptedKeyForSecureFields: pulumi.decodeOptionalInput(
        map['encryptedKeyForSecureFields'],
        pulumi.decodeString,
      ),
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
