// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_connection_info.dart';

/// Input for the task that gets the list of tables contained within a provided list of Oracle schemas.
class const GetUserTablesOracleTaskInput({
  /// Information for connecting to Oracle source
  required final pulumi.Input<OracleConnectionInfo> connectionInfo,

  /// List of Oracle schemas for which to collect tables
  required final pulumi.Input<List<String>> selectedSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionInfo':
          pulumi.Input.mapInputValue<
            OracleConnectionInfo,
            Map<String, dynamic>
          >(connectionInfo, (value) => value.toMap()),
      'selectedSchemas': selectedSchemas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionInfo: pulumi.decodeObjectInput(
        map['connectionInfo'],
        OracleConnectionInfo.fromMap,
      ),
      selectedSchemas: pulumi.decodeInput(
        map['selectedSchemas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
