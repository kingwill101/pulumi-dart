// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputMigrationLevelResponse({
  /// Number of databases to include
  final pulumi.Input<double?>? databaseCount,

  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Result type
  /// Expected value is 'MigrationLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Source server name
  required final pulumi.Input<String> sourceServer,

  /// Source server type.
  required final pulumi.Input<String> sourceServerType,

  /// Source server version
  required final pulumi.Input<String> sourceServerVersion,

  /// Migration start time
  required final pulumi.Input<String> startedOn,

  /// Migration status
  required final pulumi.Input<String> state,

  /// Target server name
  required final pulumi.Input<String> targetServer,

  /// Target server type.
  required final pulumi.Input<String> targetServerType,

  /// Target server version
  required final pulumi.Input<String> targetServerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseCount': ?databaseCount,
      'endedOn': endedOn,
      'id': id,
      'resultType': resultType,
      'sourceServer': sourceServer,
      'sourceServerType': sourceServerType,
      'sourceServerVersion': sourceServerVersion,
      'startedOn': startedOn,
      'state': state,
      'targetServer': targetServer,
      'targetServerType': targetServerType,
      'targetServerVersion': targetServerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseCount: pulumi.decodeOptionalInput(
        map['databaseCount'],
        pulumi.decodeNumber,
      ),
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      sourceServer: pulumi.decodeInput(
        map['sourceServer'],
        pulumi.decodeString,
      ),
      sourceServerType: pulumi.decodeInput(
        map['sourceServerType'],
        pulumi.decodeString,
      ),
      sourceServerVersion: pulumi.decodeInput(
        map['sourceServerVersion'],
        pulumi.decodeString,
      ),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      targetServer: pulumi.decodeInput(
        map['targetServer'],
        pulumi.decodeString,
      ),
      targetServerType: pulumi.decodeInput(
        map['targetServerType'],
        pulumi.decodeString,
      ),
      targetServerVersion: pulumi.decodeInput(
        map['targetServerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
