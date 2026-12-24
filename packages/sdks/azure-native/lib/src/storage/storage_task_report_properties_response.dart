// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage task execution report for a run instance.
class const StorageTaskReportPropertiesResponse({
  /// End time of the run instance. Filter options such as startTime gt '2023-06-26T20:51:24.4494016Z' and other comparison operators can be used as described for DateTime properties in https://learn.microsoft.com/rest/api/storageservices/querying-tables-and-entities#supported-comparison-operators
  required final pulumi.Input<String> finishTime,

  /// Total number of objects where task operation failed when was attempted. Filter options such as objectFailedCount eq 0 and other comparison operators can be used as described for Numerical properties in https://learn.microsoft.com/rest/api/storageservices/querying-tables-and-entities#supported-comparison-operators
  required final pulumi.Input<String> objectFailedCount,

  /// Total number of objects that meet the storage tasks condition and were operated upon. Filter options such as objectsOperatedOnCount ge 100 and other comparison operators can be used as described for Numerical properties in https://learn.microsoft.com/rest/api/storageservices/querying-tables-and-entities#supported-comparison-operators
  required final pulumi.Input<String> objectsOperatedOnCount,

  /// Total number of objects where task operation succeeded when was attempted.Filter options such as objectsSucceededCount gt 150 and other comparison operators can be used as described for Numerical properties in https://learn.microsoft.com/rest/api/storageservices/querying-tables-and-entities#supported-comparison-operators
  required final pulumi.Input<String> objectsSucceededCount,

  /// Total number of objects that meet the condition as defined in the storage task assignment execution context. Filter options such as objectsTargetedCount gt 50 and other comparison operators can be used as described for Numerical properties in https://learn.microsoft.com/rest/api/storageservices/querying-tables-and-entities#supported-comparison-operators
  required final pulumi.Input<String> objectsTargetedCount,

  /// Represents the overall result of the execution for the run instance
  required final pulumi.Input<String> runResult,

  /// Represents the status of the execution.
  required final pulumi.Input<String> runStatusEnum,

  /// Well known Azure Storage error code that represents the error encountered during execution of the run instance.
  required final pulumi.Input<String> runStatusError,

  /// Start time of the run instance. Filter options such as startTime gt '2023-06-26T20:51:24.4494016Z' and other comparison operators can be used as described for DateTime properties in https://learn.microsoft.com/rest/api/storageservices/querying-tables-and-entities#supported-comparison-operators
  required final pulumi.Input<String> startTime,

  /// Represents the Storage Account Id where the storage task definition was applied and executed.
  required final pulumi.Input<String> storageAccountId,

  /// Full path to the verbose report stored in the reporting container as specified in the assignment execution context for the storage account.
  required final pulumi.Input<String> summaryReportPath,

  /// Represents the Storage Task Assignment Id associated with the storage task that provided an execution context.
  required final pulumi.Input<String> taskAssignmentId,

  /// Storage Task Arm Id.
  required final pulumi.Input<String> taskId,

  /// Storage Task Version
  required final pulumi.Input<String> taskVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'finishTime': finishTime,
      'objectFailedCount': objectFailedCount,
      'objectsOperatedOnCount': objectsOperatedOnCount,
      'objectsSucceededCount': objectsSucceededCount,
      'objectsTargetedCount': objectsTargetedCount,
      'runResult': runResult,
      'runStatusEnum': runStatusEnum,
      'runStatusError': runStatusError,
      'startTime': startTime,
      'storageAccountId': storageAccountId,
      'summaryReportPath': summaryReportPath,
      'taskAssignmentId': taskAssignmentId,
      'taskId': taskId,
      'taskVersion': taskVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      finishTime: pulumi.decodeInput(map['finishTime'], pulumi.decodeString),
      objectFailedCount: pulumi.decodeInput(
        map['objectFailedCount'],
        pulumi.decodeString,
      ),
      objectsOperatedOnCount: pulumi.decodeInput(
        map['objectsOperatedOnCount'],
        pulumi.decodeString,
      ),
      objectsSucceededCount: pulumi.decodeInput(
        map['objectsSucceededCount'],
        pulumi.decodeString,
      ),
      objectsTargetedCount: pulumi.decodeInput(
        map['objectsTargetedCount'],
        pulumi.decodeString,
      ),
      runResult: pulumi.decodeInput(map['runResult'], pulumi.decodeString),
      runStatusEnum: pulumi.decodeInput(
        map['runStatusEnum'],
        pulumi.decodeString,
      ),
      runStatusError: pulumi.decodeInput(
        map['runStatusError'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      summaryReportPath: pulumi.decodeInput(
        map['summaryReportPath'],
        pulumi.decodeString,
      ),
      taskAssignmentId: pulumi.decodeInput(
        map['taskAssignmentId'],
        pulumi.decodeString,
      ),
      taskId: pulumi.decodeInput(map['taskId'], pulumi.decodeString),
      taskVersion: pulumi.decodeInput(map['taskVersion'], pulumi.decodeString),
    );
  }
}
