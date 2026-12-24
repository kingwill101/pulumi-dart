// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_connection_info.dart';

/// Input for the task that validates Oracle database connection
class const ConnectToSourceOracleSyncTaskInput({
  /// Information for connecting to Oracle source
  required final pulumi.Input<OracleConnectionInfo> sourceConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            OracleConnectionInfo,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        OracleConnectionInfo.fromMap,
      ),
    );
  }
}
