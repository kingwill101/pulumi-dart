// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'step_response.dart';
import 'system_data_response.dart';

/// Result data returned by getUpdateRun.
class const GetUpdateRunResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// More detailed description of the step.
  final String? description,

  /// Duration of the update run.
  final String? duration,

  /// When the step reached a terminal state.
  final String? endTimeUtc,

  /// Error message, specified if the step is in a failed state.
  final String? errorMessage,

  /// Expected execution time of a given step. This is optionally authored in the update action plan and can be empty.
  final String? expectedExecutionTime,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Timestamp of the most recently completed step in the update run.
  final String? lastUpdatedTime,

  /// Completion time of this step or the last completed sub-step.
  final String? lastUpdatedTimeUtc,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Provisioning state of the UpdateRuns proxy resource.
  final String? provisioningState,

  /// When the step started, or empty if it has not started executing.
  final String? startTimeUtc,

  /// State of the update run.
  final String? state,

  /// Status of the step, bubbled up from the ECE action plan for installation attempts. Values are: 'Success', 'Error', 'InProgress', and 'Unknown status'.
  final String? status,

  /// Recursive model for child steps of this step.
  final List<StepResponse>? steps,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Timestamp of the update run was started.
  final String? timeStarted,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'duration': ?duration,
      'endTimeUtc': ?endTimeUtc,
      'errorMessage': ?errorMessage,
      'expectedExecutionTime': ?expectedExecutionTime,
      'id': ?id,
      'lastUpdatedTime': ?lastUpdatedTime,
      'lastUpdatedTimeUtc': ?lastUpdatedTimeUtc,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'startTimeUtc': ?startTimeUtc,
      'state': ?state,
      'status': ?status,
      'steps': ?switch (steps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<StepResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'timeStarted': ?timeStarted,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeString),
      endTimeUtc: pulumi.decodeOptional(map['endTimeUtc'], pulumi.decodeString),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      expectedExecutionTime: pulumi.decodeOptional(
        map['expectedExecutionTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdatedTime: pulumi.decodeOptional(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      lastUpdatedTimeUtc: pulumi.decodeOptional(
        map['lastUpdatedTimeUtc'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      startTimeUtc: pulumi.decodeOptional(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      steps: pulumi.decodeOptional(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, StepResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      timeStarted: pulumi.decodeOptional(
        map['timeStarted'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
