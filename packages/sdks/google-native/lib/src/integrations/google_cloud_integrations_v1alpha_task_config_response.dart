// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_coordinate_response.dart';
import 'google_cloud_integrations_v1alpha_failure_policy_response.dart';
import 'google_cloud_integrations_v1alpha_next_task_response.dart';
import 'google_cloud_integrations_v1alpha_success_policy_response.dart';

/// The task configuration details. This is not the implementation of Task. There might be multiple TaskConfigs for the same Task.
class const GoogleCloudIntegrationsV1alphaTaskConfigResponse({
  /// Optional. User-provided description intended to give additional business context about the task.
  required final pulumi.Input<String> description,

  /// Optional. User-provided label that is attached to this TaskConfig in the UI.
  required final pulumi.Input<String> displayName,

  /// Optional. Optional Error catcher id of the error catch flow which will be executed when execution error happens in the task
  required final pulumi.Input<String> errorCatcherId,

  /// Optional. External task type of the task
  required final pulumi.Input<String> externalTaskType,

  /// Optional. Determines the number of times the task will be retried on failure and with what retry strategy. This is applicable for asynchronous calls to Eventbus alone (Post To Queue, Schedule etc.).
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaFailurePolicyResponse
  >
  failurePolicy,

  /// Optional. If set, overrides the option configured in the Task implementation class.
  required final pulumi.Input<String> jsonValidationOption,

  /// Optional. The set of tasks that are next in line to be executed as per the execution graph defined for the parent event, specified by `event_config_id`. Each of these next tasks are executed only if the condition associated with them evaluates to true.
  required final pulumi.Input<
    List<GoogleCloudIntegrationsV1alphaNextTaskResponse>
  >
  nextTasks,

  /// Optional. The policy dictating the execution of the next set of tasks for the current task.
  required final pulumi.Input<String> nextTasksExecutionPolicy,

  /// Optional. The customized parameters the user can pass to this task.
  required final pulumi.Input<Map<String, String>> parameters,

  /// Optional. Informs the front-end application where to draw this error catcher config on the UI.
  required final pulumi.Input<GoogleCloudIntegrationsV1alphaCoordinateResponse>
  position,

  /// Optional. Determines what action to take upon successful task completion.
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaSuccessPolicyResponse
  >
  successPolicy,

  /// Optional. Determines the number of times the task will be retried on failure and with what retry strategy. This is applicable for synchronous calls to Eventbus alone (Post).
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaFailurePolicyResponse
  >
  synchronousCallFailurePolicy,

  /// Optional. The name for the task.
  required final pulumi.Input<String> task,

  /// Optional. The policy dictating the execution strategy of this task.
  required final pulumi.Input<String> taskExecutionStrategy,

  /// The identifier of this task within its parent event config, specified by the client. This should be unique among all the tasks belong to the same event config. We use this field as the identifier to find next tasks (via field `next_tasks.task_id`).
  required final pulumi.Input<String> taskId,

  /// Optional. Used to define task-template name if task is of type task-template
  required final pulumi.Input<String> taskTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'displayName': displayName,
      'errorCatcherId': errorCatcherId,
      'externalTaskType': externalTaskType,
      'failurePolicy':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaFailurePolicyResponse,
            Map<String, dynamic>
          >(failurePolicy, (value) => value.toMap()),
      'jsonValidationOption': jsonValidationOption,
      'nextTasks':
          pulumi.Input.mapInputValue<
            List<GoogleCloudIntegrationsV1alphaNextTaskResponse>,
            List<Map<String, dynamic>>
          >(
            nextTasks,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaNextTaskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nextTasksExecutionPolicy': nextTasksExecutionPolicy,
      'parameters': parameters,
      'position':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaCoordinateResponse,
            Map<String, dynamic>
          >(position, (value) => value.toMap()),
      'successPolicy':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaSuccessPolicyResponse,
            Map<String, dynamic>
          >(successPolicy, (value) => value.toMap()),
      'synchronousCallFailurePolicy':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaFailurePolicyResponse,
            Map<String, dynamic>
          >(synchronousCallFailurePolicy, (value) => value.toMap()),
      'task': task,
      'taskExecutionStrategy': taskExecutionStrategy,
      'taskId': taskId,
      'taskTemplate': taskTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      errorCatcherId: pulumi.decodeInput(
        map['errorCatcherId'],
        pulumi.decodeString,
      ),
      externalTaskType: pulumi.decodeInput(
        map['externalTaskType'],
        pulumi.decodeString,
      ),
      failurePolicy: pulumi.decodeObjectInput(
        map['failurePolicy'],
        GoogleCloudIntegrationsV1alphaFailurePolicyResponse.fromMap,
      ),
      jsonValidationOption: pulumi.decodeInput(
        map['jsonValidationOption'],
        pulumi.decodeString,
      ),
      nextTasks: pulumi.decodeInput(
        map['nextTasks'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaNextTaskResponse.fromMap,
        ),
      ),
      nextTasksExecutionPolicy: pulumi.decodeInput(
        map['nextTasksExecutionPolicy'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      position: pulumi.decodeObjectInput(
        map['position'],
        GoogleCloudIntegrationsV1alphaCoordinateResponse.fromMap,
      ),
      successPolicy: pulumi.decodeObjectInput(
        map['successPolicy'],
        GoogleCloudIntegrationsV1alphaSuccessPolicyResponse.fromMap,
      ),
      synchronousCallFailurePolicy: pulumi.decodeObjectInput(
        map['synchronousCallFailurePolicy'],
        GoogleCloudIntegrationsV1alphaFailurePolicyResponse.fromMap,
      ),
      task: pulumi.decodeInput(map['task'], pulumi.decodeString),
      taskExecutionStrategy: pulumi.decodeInput(
        map['taskExecutionStrategy'],
        pulumi.decodeString,
      ),
      taskId: pulumi.decodeInput(map['taskId'], pulumi.decodeString),
      taskTemplate: pulumi.decodeInput(
        map['taskTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
