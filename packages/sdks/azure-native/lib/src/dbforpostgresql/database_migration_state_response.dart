// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Migration state of a database.
class const DatabaseMigrationStateResponse({
  /// Change Data Capture applied changes counter.
  final pulumi.Input<int?>? appliedChanges,

  /// Change Data Capture delete counter.
  final pulumi.Input<int?>? cdcDeleteCounter,

  /// Change Data Capture insert counter.
  final pulumi.Input<int?>? cdcInsertCounter,

  /// Change Data Capture update counter.
  final pulumi.Input<int?>? cdcUpdateCounter,

  /// Name of database.
  final pulumi.Input<String?>? databaseName,

  /// End time of a migration state.
  final pulumi.Input<String?>? endedOn,

  /// Number of tables loaded during the migration of a database.
  final pulumi.Input<int?>? fullLoadCompletedTables,

  /// Number of tables encountering errors during the migration of a database.
  final pulumi.Input<int?>? fullLoadErroredTables,

  /// Number of tables loading during the migration of a database.
  final pulumi.Input<int?>? fullLoadLoadingTables,

  /// Number of tables queued for the migration of a database.
  final pulumi.Input<int?>? fullLoadQueuedTables,

  /// Change Data Capture incoming changes counter.
  final pulumi.Input<int?>? incomingChanges,

  /// Lag in seconds between source and target during online phase.
  final pulumi.Input<int?>? latency,

  /// Error message, if any, for the migration state.
  final pulumi.Input<String?>? message,

  /// Migration operation of a database.
  final pulumi.Input<String?>? migrationOperation,

  /// Migration state of a database.
  final pulumi.Input<String?>? migrationState,

  /// Start time of a migration state.
  final pulumi.Input<String?>? startedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliedChanges': ?appliedChanges,
      'cdcDeleteCounter': ?cdcDeleteCounter,
      'cdcInsertCounter': ?cdcInsertCounter,
      'cdcUpdateCounter': ?cdcUpdateCounter,
      'databaseName': ?databaseName,
      'endedOn': ?endedOn,
      'fullLoadCompletedTables': ?fullLoadCompletedTables,
      'fullLoadErroredTables': ?fullLoadErroredTables,
      'fullLoadLoadingTables': ?fullLoadLoadingTables,
      'fullLoadQueuedTables': ?fullLoadQueuedTables,
      'incomingChanges': ?incomingChanges,
      'latency': ?latency,
      'message': ?message,
      'migrationOperation': ?migrationOperation,
      'migrationState': ?migrationState,
      'startedOn': ?startedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliedChanges: pulumi.decodeOptionalInput(
        map['appliedChanges'],
        pulumi.decodeInt,
      ),
      cdcDeleteCounter: pulumi.decodeOptionalInput(
        map['cdcDeleteCounter'],
        pulumi.decodeInt,
      ),
      cdcInsertCounter: pulumi.decodeOptionalInput(
        map['cdcInsertCounter'],
        pulumi.decodeInt,
      ),
      cdcUpdateCounter: pulumi.decodeOptionalInput(
        map['cdcUpdateCounter'],
        pulumi.decodeInt,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      endedOn: pulumi.decodeOptionalInput(map['endedOn'], pulumi.decodeString),
      fullLoadCompletedTables: pulumi.decodeOptionalInput(
        map['fullLoadCompletedTables'],
        pulumi.decodeInt,
      ),
      fullLoadErroredTables: pulumi.decodeOptionalInput(
        map['fullLoadErroredTables'],
        pulumi.decodeInt,
      ),
      fullLoadLoadingTables: pulumi.decodeOptionalInput(
        map['fullLoadLoadingTables'],
        pulumi.decodeInt,
      ),
      fullLoadQueuedTables: pulumi.decodeOptionalInput(
        map['fullLoadQueuedTables'],
        pulumi.decodeInt,
      ),
      incomingChanges: pulumi.decodeOptionalInput(
        map['incomingChanges'],
        pulumi.decodeInt,
      ),
      latency: pulumi.decodeOptionalInput(map['latency'], pulumi.decodeInt),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      migrationOperation: pulumi.decodeOptionalInput(
        map['migrationOperation'],
        pulumi.decodeString,
      ),
      migrationState: pulumi.decodeOptionalInput(
        map['migrationState'],
        pulumi.decodeString,
      ),
      startedOn: pulumi.decodeOptionalInput(
        map['startedOn'],
        pulumi.decodeString,
      ),
    );
  }
}
