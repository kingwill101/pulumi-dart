// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'override_task_step_properties_response.dart';

/// The parameters for a task run request.
class TaskRunRequestResponse {
  /// The dedicated agent pool for the run.
  final pulumi.Input<String?>? agentPoolName;

  /// The value that indicates whether archiving is enabled for the run or not.
  final pulumi.Input<bool?>? isArchiveEnabled;

  /// The template that describes the repository and tag information for run log artifact.
  final pulumi.Input<String?>? logTemplate;

  /// Set of overridable parameters that can be passed when running a Task.
  final pulumi.Input<OverrideTaskStepPropertiesResponse?>?
  overrideTaskStepProperties;

  /// The resource ID of task against which run has to be queued.
  final pulumi.Input<String> taskId;

  /// The type of the run request.
  /// Expected value is 'TaskRunRequest'.
  final pulumi.Input<String> type;

  /// Creates a new [TaskRunRequestResponse].
  /// [agentPoolName] The dedicated agent pool for the run.
  /// [isArchiveEnabled] The value that indicates whether archiving is enabled for the run or not.
  /// [logTemplate] The template that describes the repository and tag information for run log artifact.
  /// [overrideTaskStepProperties] Set of overridable parameters that can be passed when running a Task.
  /// [taskId] The resource ID of task against which run has to be queued.
  /// [type] The type of the run request.
  new({
    this.agentPoolName,
    pulumi.Input<bool?>? isArchiveEnabled,
    this.logTemplate,
    this.overrideTaskStepProperties,
    required this.taskId,
    required this.type,
  }) : isArchiveEnabled = isArchiveEnabled ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPoolName': ?agentPoolName,
      'isArchiveEnabled': ?isArchiveEnabled,
      'logTemplate': ?logTemplate,
      'overrideTaskStepProperties':
          ?pulumi.Input.mapOptionalInputValue<
            OverrideTaskStepPropertiesResponse,
            Map<String, dynamic>
          >(overrideTaskStepProperties, (value) => value.toMap()),
      'taskId': taskId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPoolName: pulumi.decodeOptionalInput(
        map['agentPoolName'],
        pulumi.decodeString,
      ),
      isArchiveEnabled: pulumi.decodeOptionalInput(
        map['isArchiveEnabled'],
        pulumi.decodeBool,
      ),
      logTemplate: pulumi.decodeOptionalInput(
        map['logTemplate'],
        pulumi.decodeString,
      ),
      overrideTaskStepProperties: pulumi.decodeOptionalObjectInput(
        map['overrideTaskStepProperties'],
        OverrideTaskStepPropertiesResponse.fromMap,
      ),
      taskId: pulumi.decodeInput(map['taskId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
