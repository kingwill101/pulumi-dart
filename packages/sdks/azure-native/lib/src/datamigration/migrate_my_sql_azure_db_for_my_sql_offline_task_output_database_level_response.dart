// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_item_migration_summary_result_response.dart';
import 'reportable_exception_response.dart';

class const MigrateMySqlAzureDbForMySqlOfflineTaskOutputDatabaseLevelResponse({
  /// Name of the database
  required final pulumi.Input<String> databaseName,

  /// Migration end time
  required final pulumi.Input<String> endedOn,

  /// Number of database/object errors.
  required final pulumi.Input<double> errorCount,

  /// Wildcard string prefix to use for querying all errors of the item
  required final pulumi.Input<String> errorPrefix,

  /// Migration exceptions and warnings.
  required final pulumi.Input<List<ReportableExceptionResponse>>
  exceptionsAndWarnings,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Last time the storage was updated
  required final pulumi.Input<String> lastStorageUpdate,

  /// Migration progress message
  required final pulumi.Input<String> message,

  /// Number of objects
  required final pulumi.Input<double> numberOfObjects,

  /// Number of successfully completed objects
  required final pulumi.Input<double> numberOfObjectsCompleted,

  /// Summary of object results in the migration
  required final pulumi.Input<
    Map<String, DataItemMigrationSummaryResultResponse>
  >
  objectSummary,

  /// Wildcard string prefix to use for querying all sub-tem results of the item
  required final pulumi.Input<String> resultPrefix,

  /// Result type
  /// Expected value is 'DatabaseLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Migration stage that this database is in
  required final pulumi.Input<String> stage,

  /// Migration start time
  required final pulumi.Input<String> startedOn,

  /// Current state of migration
  required final pulumi.Input<String> state,

  /// Status message
  required final pulumi.Input<String> statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'endedOn': endedOn,
      'errorCount': errorCount,
      'errorPrefix': errorPrefix,
      'exceptionsAndWarnings':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            exceptionsAndWarnings,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'lastStorageUpdate': lastStorageUpdate,
      'message': message,
      'numberOfObjects': numberOfObjects,
      'numberOfObjectsCompleted': numberOfObjectsCompleted,
      'objectSummary':
          pulumi.Input.mapInputValue<
            Map<String, DataItemMigrationSummaryResultResponse>,
            Map<String, Map<String, dynamic>>
          >(
            objectSummary,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DataItemMigrationSummaryResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resultPrefix': resultPrefix,
      'resultType': resultType,
      'stage': stage,
      'startedOn': startedOn,
      'state': state,
      'statusMessage': statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      errorCount: pulumi.decodeInput(map['errorCount'], pulumi.decodeNumber),
      errorPrefix: pulumi.decodeInput(map['errorPrefix'], pulumi.decodeString),
      exceptionsAndWarnings: pulumi.decodeInput(
        map['exceptionsAndWarnings'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastStorageUpdate: pulumi.decodeInput(
        map['lastStorageUpdate'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      numberOfObjects: pulumi.decodeInput(
        map['numberOfObjects'],
        pulumi.decodeNumber,
      ),
      numberOfObjectsCompleted: pulumi.decodeInput(
        map['numberOfObjectsCompleted'],
        pulumi.decodeNumber,
      ),
      objectSummary: pulumi.decodeInput(
        map['objectSummary'],
        (value) => pulumi.decodeObjectMap(
          value,
          DataItemMigrationSummaryResultResponse.fromMap,
        ),
      ),
      resultPrefix: pulumi.decodeInput(
        map['resultPrefix'],
        pulumi.decodeString,
      ),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
