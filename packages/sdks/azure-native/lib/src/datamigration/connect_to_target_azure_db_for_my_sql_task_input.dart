// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'my_sql_connection_info.dart';

/// Input for the task that validates connection to Azure Database for MySQL and target server requirements
class ConnectToTargetAzureDbForMySqlTaskInput {
  /// Flag for whether or not the migration is offline
  final pulumi.Input<bool?>? isOfflineMigration;

  /// Connection information for source MySQL server
  final pulumi.Input<MySqlConnectionInfo> sourceConnectionInfo;

  /// Connection information for target Azure Database for MySQL server
  final pulumi.Input<MySqlConnectionInfo> targetConnectionInfo;

  /// Creates a new [ConnectToTargetAzureDbForMySqlTaskInput].
  /// [isOfflineMigration] Flag for whether or not the migration is offline
  /// [sourceConnectionInfo] Connection information for source MySQL server
  /// [targetConnectionInfo] Connection information for target Azure Database for MySQL server
  new({
    pulumi.Input<bool?>? isOfflineMigration,
    required this.sourceConnectionInfo,
    required this.targetConnectionInfo,
  }) : isOfflineMigration = isOfflineMigration ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isOfflineMigration': ?isOfflineMigration,
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<MySqlConnectionInfo, Map<String, dynamic>>(
            sourceConnectionInfo,
            (value) => value.toMap(),
          ),
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<MySqlConnectionInfo, Map<String, dynamic>>(
            targetConnectionInfo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isOfflineMigration: pulumi.decodeOptionalInput(
        map['isOfflineMigration'],
        pulumi.decodeBool,
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        MySqlConnectionInfo.fromMap,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        MySqlConnectionInfo.fromMap,
      ),
    );
  }
}
