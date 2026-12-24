// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_task_assignment_execution_context_response.dart';
import 'storage_task_assignment_report_response.dart';
import 'storage_task_report_properties_response.dart';

/// Properties of the storage task assignment.
class const StorageTaskAssignmentPropertiesResponse({
  /// Text that describes the purpose of the storage task assignment
  required final pulumi.Input<String> description,

  /// Whether the storage task assignment is enabled or not
  required final pulumi.Input<bool> enabled,

  /// The storage task assignment execution context
  required final pulumi.Input<StorageTaskAssignmentExecutionContextResponse>
  executionContext,

  /// Represents the provisioning state of the storage task assignment.
  required final pulumi.Input<String> provisioningState,

  /// The storage task assignment report
  required final pulumi.Input<StorageTaskAssignmentReportResponse> report,

  /// Run status of storage task assignment
  final pulumi.Input<StorageTaskReportPropertiesResponse?>? runStatus,

  /// Id of the corresponding storage task
  required final pulumi.Input<String> taskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'enabled': enabled,
      'executionContext':
          pulumi.Input.mapInputValue<
            StorageTaskAssignmentExecutionContextResponse,
            Map<String, dynamic>
          >(executionContext, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'report':
          pulumi.Input.mapInputValue<
            StorageTaskAssignmentReportResponse,
            Map<String, dynamic>
          >(report, (value) => value.toMap()),
      'runStatus':
          ?pulumi.Input.mapOptionalInputValue<
            StorageTaskReportPropertiesResponse,
            Map<String, dynamic>
          >(runStatus, (value) => value.toMap()),
      'taskId': taskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      executionContext: pulumi.decodeObjectInput(
        map['executionContext'],
        StorageTaskAssignmentExecutionContextResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      report: pulumi.decodeObjectInput(
        map['report'],
        StorageTaskAssignmentReportResponse.fromMap,
      ),
      runStatus: pulumi.decodeOptionalObjectInput(
        map['runStatus'],
        StorageTaskReportPropertiesResponse.fromMap,
      ),
      taskId: pulumi.decodeInput(map['taskId'], pulumi.decodeString),
    );
  }
}
