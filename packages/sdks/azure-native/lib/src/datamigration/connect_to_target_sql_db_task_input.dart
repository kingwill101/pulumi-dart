// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_connection_info.dart';

/// Input for the task that validates connection to SQL DB and target server requirements
class const ConnectToTargetSqlDbTaskInput({
  /// Boolean flag indicating whether to query object counts for each database on the target server
  final pulumi.Input<bool?>? queryObjectCounts,

  /// Connection information for target SQL DB
  required final pulumi.Input<SqlConnectionInfo> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryObjectCounts': ?queryObjectCounts,
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<SqlConnectionInfo, Map<String, dynamic>>(
            targetConnectionInfo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryObjectCounts: pulumi.decodeOptionalInput(
        map['queryObjectCounts'],
        pulumi.decodeBool,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        SqlConnectionInfo.fromMap,
      ),
    );
  }
}
