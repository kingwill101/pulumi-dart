// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigrateSqlServerSqlMISyncTaskOutputMigrationLevelResponse({
  /// Count of databases
  required final pulumi.Input<int> databaseCount,

  /// Number of database level errors
  required final pulumi.Input<int> databaseErrorCount,

  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Result type
  /// Expected value is 'MigrationLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Source server brand version
  required final pulumi.Input<String> sourceServerBrandVersion,

  /// Source server name
  required final pulumi.Input<String> sourceServerName,

  /// Source server version
  required final pulumi.Input<String> sourceServerVersion,

  /// Migration start time
  required final pulumi.Input<String> startedOn,

  /// Current state of migration
  required final pulumi.Input<String> state,

  /// Target server brand version
  required final pulumi.Input<String> targetServerBrandVersion,

  /// Target server name
  required final pulumi.Input<String> targetServerName,

  /// Target server version
  required final pulumi.Input<String> targetServerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseCount': databaseCount,
      'databaseErrorCount': databaseErrorCount,
      'endedOn': endedOn,
      'id': id,
      'resultType': resultType,
      'sourceServerBrandVersion': sourceServerBrandVersion,
      'sourceServerName': sourceServerName,
      'sourceServerVersion': sourceServerVersion,
      'startedOn': startedOn,
      'state': state,
      'targetServerBrandVersion': targetServerBrandVersion,
      'targetServerName': targetServerName,
      'targetServerVersion': targetServerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseCount: pulumi.decodeInput(map['databaseCount'], pulumi.decodeInt),
      databaseErrorCount: pulumi.decodeInput(
        map['databaseErrorCount'],
        pulumi.decodeInt,
      ),
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      sourceServerBrandVersion: pulumi.decodeInput(
        map['sourceServerBrandVersion'],
        pulumi.decodeString,
      ),
      sourceServerName: pulumi.decodeInput(
        map['sourceServerName'],
        pulumi.decodeString,
      ),
      sourceServerVersion: pulumi.decodeInput(
        map['sourceServerVersion'],
        pulumi.decodeString,
      ),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      targetServerBrandVersion: pulumi.decodeInput(
        map['targetServerBrandVersion'],
        pulumi.decodeString,
      ),
      targetServerName: pulumi.decodeInput(
        map['targetServerName'],
        pulumi.decodeString,
      ),
      targetServerVersion: pulumi.decodeInput(
        map['targetServerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
