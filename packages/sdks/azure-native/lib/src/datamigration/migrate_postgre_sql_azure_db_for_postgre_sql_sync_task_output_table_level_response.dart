// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputTableLevelResponse({
  /// Number of applied deletes
  required final pulumi.Input<double> cdcDeleteCounter,

  /// Number of applied inserts
  required final pulumi.Input<double> cdcInsertCounter,

  /// Number of applied updates
  required final pulumi.Input<double> cdcUpdateCounter,

  /// Number of data errors occurred
  required final pulumi.Input<double> dataErrorsCounter,

  /// Name of the database
  required final pulumi.Input<String> databaseName,

  /// Full load end time
  required final pulumi.Input<String> fullLoadEndedOn,

  /// Estimate to finish full load
  required final pulumi.Input<String> fullLoadEstFinishTime,

  /// Full load start time
  required final pulumi.Input<String> fullLoadStartedOn,

  /// Number of rows applied in full load
  required final pulumi.Input<double> fullLoadTotalRows,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Last modified time on target
  required final pulumi.Input<String> lastModifiedTime,

  /// Result type
  /// Expected value is 'TableLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Current state of the table migration
  required final pulumi.Input<String> state,

  /// Name of the table
  required final pulumi.Input<String> tableName,

  /// Total number of applied changes
  required final pulumi.Input<double> totalChangesApplied,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdcDeleteCounter': cdcDeleteCounter,
      'cdcInsertCounter': cdcInsertCounter,
      'cdcUpdateCounter': cdcUpdateCounter,
      'dataErrorsCounter': dataErrorsCounter,
      'databaseName': databaseName,
      'fullLoadEndedOn': fullLoadEndedOn,
      'fullLoadEstFinishTime': fullLoadEstFinishTime,
      'fullLoadStartedOn': fullLoadStartedOn,
      'fullLoadTotalRows': fullLoadTotalRows,
      'id': id,
      'lastModifiedTime': lastModifiedTime,
      'resultType': resultType,
      'state': state,
      'tableName': tableName,
      'totalChangesApplied': totalChangesApplied,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      dataErrorsCounter: pulumi.decodeInput(
        map['dataErrorsCounter'],
        pulumi.decodeNumber,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      fullLoadEndedOn: pulumi.decodeInput(
        map['fullLoadEndedOn'],
        pulumi.decodeString,
      ),
      fullLoadEstFinishTime: pulumi.decodeInput(
        map['fullLoadEstFinishTime'],
        pulumi.decodeString,
      ),
      fullLoadStartedOn: pulumi.decodeInput(
        map['fullLoadStartedOn'],
        pulumi.decodeString,
      ),
      fullLoadTotalRows: pulumi.decodeInput(
        map['fullLoadTotalRows'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastModifiedTime: pulumi.decodeInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      totalChangesApplied: pulumi.decodeInput(
        map['totalChangesApplied'],
        pulumi.decodeNumber,
      ),
    );
  }
}
