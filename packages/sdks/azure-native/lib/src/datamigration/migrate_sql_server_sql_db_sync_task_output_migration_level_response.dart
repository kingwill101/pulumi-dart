// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigrateSqlServerSqlDbSyncTaskOutputMigrationLevelResponse({
  /// Count of databases
  required final pulumi.Input<int> databaseCount,

  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Result type
  /// Expected value is 'MigrationLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Source server name
  required final pulumi.Input<String> sourceServer,

  /// Source server version
  required final pulumi.Input<String> sourceServerVersion,

  /// Migration start time
  required final pulumi.Input<String> startedOn,

  /// Target server name
  required final pulumi.Input<String> targetServer,

  /// Target server version
  required final pulumi.Input<String> targetServerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseCount': databaseCount,
      'endedOn': endedOn,
      'id': id,
      'resultType': resultType,
      'sourceServer': sourceServer,
      'sourceServerVersion': sourceServerVersion,
      'startedOn': startedOn,
      'targetServer': targetServer,
      'targetServerVersion': targetServerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseCount: pulumi.decodeInput(map['databaseCount'], pulumi.decodeInt),
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      sourceServer: pulumi.decodeInput(
        map['sourceServer'],
        pulumi.decodeString,
      ),
      sourceServerVersion: pulumi.decodeInput(
        map['sourceServerVersion'],
        pulumi.decodeString,
      ),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      targetServer: pulumi.decodeInput(
        map['targetServer'],
        pulumi.decodeString,
      ),
      targetServerVersion: pulumi.decodeInput(
        map['targetServerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
