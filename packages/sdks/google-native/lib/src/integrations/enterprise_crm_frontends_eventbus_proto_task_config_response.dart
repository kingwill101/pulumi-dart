// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_coordinate_response.dart';
import 'enterprise_crm_eventbus_proto_failure_policy_response.dart';
import 'enterprise_crm_eventbus_proto_next_task_response.dart';
import 'enterprise_crm_eventbus_proto_success_policy_response.dart';
import 'enterprise_crm_eventbus_proto_task_alert_config_response.dart';
import 'enterprise_crm_frontends_eventbus_proto_rollback_strategy_response.dart';
import 'enterprise_crm_frontends_eventbus_proto_task_entity_response.dart';

/// The task configuration details. This is not the implementation of Task. There might be multiple TaskConfigs for the same Task.
class const EnterpriseCrmFrontendsEventbusProtoTaskConfigResponse({
  /// Alert configurations on error rate, warning rate, number of runs, durations, etc.
  required final pulumi.Input<
    List<EnterpriseCrmEventbusProtoTaskAlertConfigResponse>
  >
  alertConfigs,

  /// Auto-generated.
  required final pulumi.Input<String> createTime,

  /// The creator's email address. Auto-generated from the user's email.
  required final pulumi.Input<String> creatorEmail,

  /// User-provided description intended to give more business context about the task.
  required final pulumi.Input<String> description,

  /// If this config contains a TypedTask, allow validation to succeed if an input is read from the output of another TypedTask whose output type is declared as a superclass of the requested input type. For instance, if the previous task declares an output of type Message, any task with this flag enabled will pass validation when attempting to read any proto Message type from the resultant Event parameter.
  required final pulumi.Input<bool> disableStrictTypeValidation,

  /// Optional Error catcher id of the error catch flow which will be executed when execution error happens in the task
  required final pulumi.Input<String> errorCatcherId,
  required final pulumi.Input<String> externalTaskType,

  /// Optional. Determines the number of times the task will be retried on failure and with what retry strategy. This is applicable for asynchronous calls to Eventbus alone (Post To Queue, Schedule etc.).
  required final pulumi.Input<EnterpriseCrmEventbusProtoFailurePolicyResponse>
  failurePolicy,

  /// The number of edges leading into this TaskConfig.
  required final pulumi.Input<int> incomingEdgeCount,

  /// If set, overrides the option configured in the Task implementation class.
  required final pulumi.Input<String> jsonValidationOption,

  /// User-provided label that is attached to this TaskConfig in the UI.
  required final pulumi.Input<String> label,

  /// Auto-generated.
  required final pulumi.Input<String> lastModifiedTime,

  /// The set of tasks that are next in line to be executed as per the execution graph defined for the parent event, specified by `event_config_id`. Each of these next tasks are executed only if the condition associated with them evaluates to true.
  required final pulumi.Input<List<EnterpriseCrmEventbusProtoNextTaskResponse>>
  nextTasks,

  /// The policy dictating the execution of the next set of tasks for the current task.
  required final pulumi.Input<String> nextTasksExecutionPolicy,

  /// The customized parameters the user can pass to this task.
  required final pulumi.Input<Map<String, String>> parameters,

  /// Optional. Informs the front-end application where to draw this task config on the UI.
  required final pulumi.Input<EnterpriseCrmEventbusProtoCoordinateResponse>
  position,

  /// Optional. Standard filter expression evaluated before execution. Independent of other conditions and tasks. Can be used to enable rollout. e.g. "rollout(5)" will only allow 5% of incoming traffic to task.
  required final pulumi.Input<String> precondition,

  /// Optional. User-provided label that is attached to precondition in the UI.
  required final pulumi.Input<String> preconditionLabel,

  /// Optional. Contains information about what needs to be done upon failure (either a permanent error or after it has been retried too many times).
  required final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoRollbackStrategyResponse
  >
  rollbackStrategy,

  /// Determines what action to take upon successful task completion.
  required final pulumi.Input<EnterpriseCrmEventbusProtoSuccessPolicyResponse>
  successPolicy,

  /// Optional. Determines the number of times the task will be retried on failure and with what retry strategy. This is applicable for synchronous calls to Eventbus alone (Post).
  required final pulumi.Input<EnterpriseCrmEventbusProtoFailurePolicyResponse>
  synchronousCallFailurePolicy,

  /// Copy of the task entity that this task config is an instance of.
  required final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoTaskEntityResponse
  >
  taskEntity,

  /// The policy dictating the execution strategy of this task.
  required final pulumi.Input<String> taskExecutionStrategy,

  /// The name for the task.
  required final pulumi.Input<String> taskName,

  /// REQUIRED: the identifier of this task within its parent event config, specified by the client. This should be unique among all the tasks belong to the same event config. We use this field as the identifier to find next tasks (via field `next_tasks.task_number`).
  required final pulumi.Input<String> taskNumber,

  /// A string template that allows user to configure task parameters (with either literal default values or tokens which will be resolved at execution time) for the task. It will eventually replace the old "parameters" field.
  required final pulumi.Input<String> taskSpec,

  /// Used to define task-template name if task is of type task-template
  required final pulumi.Input<String> taskTemplateName,

  /// Defines the type of the task
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertConfigs':
          pulumi.Input.mapInputValue<
            List<EnterpriseCrmEventbusProtoTaskAlertConfigResponse>,
            List<Map<String, dynamic>>
          >(
            alertConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoTaskAlertConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': createTime,
      'creatorEmail': creatorEmail,
      'description': description,
      'disableStrictTypeValidation': disableStrictTypeValidation,
      'errorCatcherId': errorCatcherId,
      'externalTaskType': externalTaskType,
      'failurePolicy':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoFailurePolicyResponse,
            Map<String, dynamic>
          >(failurePolicy, (value) => value.toMap()),
      'incomingEdgeCount': incomingEdgeCount,
      'jsonValidationOption': jsonValidationOption,
      'label': label,
      'lastModifiedTime': lastModifiedTime,
      'nextTasks':
          pulumi.Input.mapInputValue<
            List<EnterpriseCrmEventbusProtoNextTaskResponse>,
            List<Map<String, dynamic>>
          >(
            nextTasks,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoNextTaskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nextTasksExecutionPolicy': nextTasksExecutionPolicy,
      'parameters': parameters,
      'position':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoCoordinateResponse,
            Map<String, dynamic>
          >(position, (value) => value.toMap()),
      'precondition': precondition,
      'preconditionLabel': preconditionLabel,
      'rollbackStrategy':
          pulumi.Input.mapInputValue<
            EnterpriseCrmFrontendsEventbusProtoRollbackStrategyResponse,
            Map<String, dynamic>
          >(rollbackStrategy, (value) => value.toMap()),
      'successPolicy':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoSuccessPolicyResponse,
            Map<String, dynamic>
          >(successPolicy, (value) => value.toMap()),
      'synchronousCallFailurePolicy':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoFailurePolicyResponse,
            Map<String, dynamic>
          >(synchronousCallFailurePolicy, (value) => value.toMap()),
      'taskEntity':
          pulumi.Input.mapInputValue<
            EnterpriseCrmFrontendsEventbusProtoTaskEntityResponse,
            Map<String, dynamic>
          >(taskEntity, (value) => value.toMap()),
      'taskExecutionStrategy': taskExecutionStrategy,
      'taskName': taskName,
      'taskNumber': taskNumber,
      'taskSpec': taskSpec,
      'taskTemplateName': taskTemplateName,
      'taskType': taskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertConfigs: pulumi.decodeInput(
        map['alertConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoTaskAlertConfigResponse.fromMap,
        ),
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      creatorEmail: pulumi.decodeInput(
        map['creatorEmail'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disableStrictTypeValidation: pulumi.decodeInput(
        map['disableStrictTypeValidation'],
        pulumi.decodeBool,
      ),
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
        EnterpriseCrmEventbusProtoFailurePolicyResponse.fromMap,
      ),
      incomingEdgeCount: pulumi.decodeInput(
        map['incomingEdgeCount'],
        pulumi.decodeInt,
      ),
      jsonValidationOption: pulumi.decodeInput(
        map['jsonValidationOption'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      lastModifiedTime: pulumi.decodeInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      nextTasks: pulumi.decodeInput(
        map['nextTasks'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoNextTaskResponse.fromMap,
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
        EnterpriseCrmEventbusProtoCoordinateResponse.fromMap,
      ),
      precondition: pulumi.decodeInput(
        map['precondition'],
        pulumi.decodeString,
      ),
      preconditionLabel: pulumi.decodeInput(
        map['preconditionLabel'],
        pulumi.decodeString,
      ),
      rollbackStrategy: pulumi.decodeObjectInput(
        map['rollbackStrategy'],
        EnterpriseCrmFrontendsEventbusProtoRollbackStrategyResponse.fromMap,
      ),
      successPolicy: pulumi.decodeObjectInput(
        map['successPolicy'],
        EnterpriseCrmEventbusProtoSuccessPolicyResponse.fromMap,
      ),
      synchronousCallFailurePolicy: pulumi.decodeObjectInput(
        map['synchronousCallFailurePolicy'],
        EnterpriseCrmEventbusProtoFailurePolicyResponse.fromMap,
      ),
      taskEntity: pulumi.decodeObjectInput(
        map['taskEntity'],
        EnterpriseCrmFrontendsEventbusProtoTaskEntityResponse.fromMap,
      ),
      taskExecutionStrategy: pulumi.decodeInput(
        map['taskExecutionStrategy'],
        pulumi.decodeString,
      ),
      taskName: pulumi.decodeInput(map['taskName'], pulumi.decodeString),
      taskNumber: pulumi.decodeInput(map['taskNumber'], pulumi.decodeString),
      taskSpec: pulumi.decodeInput(map['taskSpec'], pulumi.decodeString),
      taskTemplateName: pulumi.decodeInput(
        map['taskTemplateName'],
        pulumi.decodeString,
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
