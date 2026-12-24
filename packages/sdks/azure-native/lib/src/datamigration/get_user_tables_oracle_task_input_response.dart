// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_connection_info_response.dart';

/// Input for the task that gets the list of tables contained within a provided list of Oracle schemas.
class const GetUserTablesOracleTaskInputResponse({
  /// Information for connecting to Oracle source
  required final pulumi.Input<OracleConnectionInfoResponse> connectionInfo,

  /// List of Oracle schemas for which to collect tables
  required final pulumi.Input<List<String>> selectedSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionInfo':
          pulumi.Input.mapInputValue<
            OracleConnectionInfoResponse,
            Map<String, dynamic>
          >(connectionInfo, (value) => value.toMap()),
      'selectedSchemas': selectedSchemas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionInfo: pulumi.decodeObjectInput(
        map['connectionInfo'],
        OracleConnectionInfoResponse.fromMap,
      ),
      selectedSchemas: pulumi.decodeInput(
        map['selectedSchemas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
