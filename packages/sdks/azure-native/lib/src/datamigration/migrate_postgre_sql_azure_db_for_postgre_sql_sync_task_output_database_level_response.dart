// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseLevelResponse({
  /// Number of applied changes
  required final pulumi.Input<double> appliedChanges,

  /// Number of cdc deletes
  required final pulumi.Input<double> cdcDeleteCounter,

  /// Number of cdc inserts
  required final pulumi.Input<double> cdcInsertCounter,

  /// Number of cdc updates
  required final pulumi.Input<double> cdcUpdateCounter,

  /// Name of the database
  required final pulumi.Input<String> databaseName,

  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Number of tables completed in full load
  required final pulumi.Input<double> fullLoadCompletedTables,

  /// Number of tables errored in full load
  required final pulumi.Input<double> fullLoadErroredTables,

  /// Number of tables loading in full load
  required final pulumi.Input<double> fullLoadLoadingTables,

  /// Number of tables queued in full load
  required final pulumi.Input<double> fullLoadQueuedTables,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Number of incoming changes
  required final pulumi.Input<double> incomingChanges,

  /// Indicates if initial load (full load) has been completed
  required final pulumi.Input<bool> initializationCompleted,

  /// CDC apply latency
  required final pulumi.Input<double> latency,

  /// Migration state that this database is in
  required final pulumi.Input<String> migrationState,

  /// Result type
  /// Expected value is 'DatabaseLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Migration start time
  required final pulumi.Input<String> startedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliedChanges': appliedChanges,
      'cdcDeleteCounter': cdcDeleteCounter,
      'cdcInsertCounter': cdcInsertCounter,
      'cdcUpdateCounter': cdcUpdateCounter,
      'databaseName': databaseName,
      'endedOn': endedOn,
      'fullLoadCompletedTables': fullLoadCompletedTables,
      'fullLoadErroredTables': fullLoadErroredTables,
      'fullLoadLoadingTables': fullLoadLoadingTables,
      'fullLoadQueuedTables': fullLoadQueuedTables,
      'id': id,
      'incomingChanges': incomingChanges,
      'initializationCompleted': initializationCompleted,
      'latency': latency,
      'migrationState': migrationState,
      'resultType': resultType,
      'startedOn': startedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliedChanges: pulumi.decodeInput(
        map['appliedChanges'],
        pulumi.decodeNumber,
      ),
      cdcDeleteCounter: pulumi.decodeInput(
        map['cdcDeleteCounter'],
        pulumi.decodeNumber,
      ),
      cdcInsertCounter: pulumi.decodeInput(
        map['cdcInsertCounter'],
        pulumi.decodeNumber,
      ),
      cdcUpdateCounter: pulumi.decodeInput(
        map['cdcUpdateCounter'],
        pulumi.decodeNumber,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      fullLoadCompletedTables: pulumi.decodeInput(
        map['fullLoadCompletedTables'],
        pulumi.decodeNumber,
      ),
      fullLoadErroredTables: pulumi.decodeInput(
        map['fullLoadErroredTables'],
        pulumi.decodeNumber,
      ),
      fullLoadLoadingTables: pulumi.decodeInput(
        map['fullLoadLoadingTables'],
        pulumi.decodeNumber,
      ),
      fullLoadQueuedTables: pulumi.decodeInput(
        map['fullLoadQueuedTables'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      incomingChanges: pulumi.decodeInput(
        map['incomingChanges'],
        pulumi.decodeNumber,
      ),
      initializationCompleted: pulumi.decodeInput(
        map['initializationCompleted'],
        pulumi.decodeBool,
      ),
      latency: pulumi.decodeInput(map['latency'], pulumi.decodeNumber),
      migrationState: pulumi.decodeInput(
        map['migrationState'],
        pulumi.decodeString,
      ),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
    );
  }
}
