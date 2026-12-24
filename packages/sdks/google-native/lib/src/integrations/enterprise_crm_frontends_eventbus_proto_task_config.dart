// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_coordinate.dart';
import 'enterprise_crm_eventbus_proto_failure_policy.dart';
import 'enterprise_crm_eventbus_proto_next_task.dart';
import 'enterprise_crm_eventbus_proto_success_policy.dart';
import 'enterprise_crm_eventbus_proto_task_alert_config.dart';
import 'enterprise_crm_frontends_eventbus_proto_rollback_strategy.dart';
import 'enterprise_crm_frontends_eventbus_proto_task_config_external_task_type.dart';
import 'enterprise_crm_frontends_eventbus_proto_task_config_json_validation_option.dart';
import 'enterprise_crm_frontends_eventbus_proto_task_config_next_tasks_execution_policy.dart';
import 'enterprise_crm_frontends_eventbus_proto_task_config_task_execution_strategy.dart';
import 'enterprise_crm_frontends_eventbus_proto_task_config_task_type.dart';
import 'enterprise_crm_frontends_eventbus_proto_task_entity.dart';

/// The task configuration details. This is not the implementation of Task. There might be multiple TaskConfigs for the same Task.
class const EnterpriseCrmFrontendsEventbusProtoTaskConfig({
  /// Alert configurations on error rate, warning rate, number of runs, durations, etc.
  final pulumi.Input<List<EnterpriseCrmEventbusProtoTaskAlertConfig>?>?
  alertConfigs,

  /// Auto-generated.
  final pulumi.Input<String?>? createTime,

  /// The creator's email address. Auto-generated from the user's email.
  final pulumi.Input<String?>? creatorEmail,

  /// User-provided description intended to give more business context about the task.
  final pulumi.Input<String?>? description,

  /// If this config contains a TypedTask, allow validation to succeed if an input is read from the output of another TypedTask whose output type is declared as a superclass of the requested input type. For instance, if the previous task declares an output of type Message, any task with this flag enabled will pass validation when attempting to read any proto Message type from the resultant Event parameter.
  final pulumi.Input<bool?>? disableStrictTypeValidation,

  /// Optional Error catcher id of the error catch flow which will be executed when execution error happens in the task
  final pulumi.Input<String?>? errorCatcherId,
  final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoTaskConfigExternalTaskType?
  >?
  externalTaskType,

  /// Optional. Determines the number of times the task will be retried on failure and with what retry strategy. This is applicable for asynchronous calls to Eventbus alone (Post To Queue, Schedule etc.).
  final pulumi.Input<EnterpriseCrmEventbusProtoFailurePolicy?>? failurePolicy,

  /// The number of edges leading into this TaskConfig.
  final pulumi.Input<int?>? incomingEdgeCount,

  /// If set, overrides the option configured in the Task implementation class.
  final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoTaskConfigJsonValidationOption?
  >?
  jsonValidationOption,

  /// User-provided label that is attached to this TaskConfig in the UI.
  final pulumi.Input<String?>? label,

  /// Auto-generated.
  final pulumi.Input<String?>? lastModifiedTime,

  /// The set of tasks that are next in line to be executed as per the execution graph defined for the parent event, specified by `event_config_id`. Each of these next tasks are executed only if the condition associated with them evaluates to true.
  final pulumi.Input<List<EnterpriseCrmEventbusProtoNextTask>?>? nextTasks,

  /// The policy dictating the execution of the next set of tasks for the current task.
  final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoTaskConfigNextTasksExecutionPolicy?
  >?
  nextTasksExecutionPolicy,

  /// The customized parameters the user can pass to this task.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Optional. Informs the front-end application where to draw this task config on the UI.
  final pulumi.Input<EnterpriseCrmEventbusProtoCoordinate?>? position,

  /// Optional. Standard filter expression evaluated before execution. Independent of other conditions and tasks. Can be used to enable rollout. e.g. "rollout(5)" will only allow 5% of incoming traffic to task.
  final pulumi.Input<String?>? precondition,

  /// Optional. User-provided label that is attached to precondition in the UI.
  final pulumi.Input<String?>? preconditionLabel,

  /// Optional. Contains information about what needs to be done upon failure (either a permanent error or after it has been retried too many times).
  final pulumi.Input<EnterpriseCrmFrontendsEventbusProtoRollbackStrategy?>?
  rollbackStrategy,

  /// Determines what action to take upon successful task completion.
  final pulumi.Input<EnterpriseCrmEventbusProtoSuccessPolicy?>? successPolicy,

  /// Optional. Determines the number of times the task will be retried on failure and with what retry strategy. This is applicable for synchronous calls to Eventbus alone (Post).
  final pulumi.Input<EnterpriseCrmEventbusProtoFailurePolicy?>?
  synchronousCallFailurePolicy,

  /// Copy of the task entity that this task config is an instance of.
  final pulumi.Input<EnterpriseCrmFrontendsEventbusProtoTaskEntity?>?
  taskEntity,

  /// The policy dictating the execution strategy of this task.
  final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoTaskConfigTaskExecutionStrategy?
  >?
  taskExecutionStrategy,

  /// The name for the task.
  final pulumi.Input<String?>? taskName,

  /// REQUIRED: the identifier of this task within its parent event config, specified by the client. This should be unique among all the tasks belong to the same event config. We use this field as the identifier to find next tasks (via field `next_tasks.task_number`).
  final pulumi.Input<String?>? taskNumber,

  /// A string template that allows user to configure task parameters (with either literal default values or tokens which will be resolved at execution time) for the task. It will eventually replace the old "parameters" field.
  final pulumi.Input<String?>? taskSpec,

  /// Used to define task-template name if task is of type task-template
  final pulumi.Input<String?>? taskTemplateName,

  /// Defines the type of the task
  final pulumi.Input<EnterpriseCrmFrontendsEventbusProtoTaskConfigTaskType?>?
  taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnterpriseCrmEventbusProtoTaskAlertConfig>,
            List<Map<String, dynamic>>
          >(
            alertConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoTaskAlertConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': ?createTime,
      'creatorEmail': ?creatorEmail,
      'description': ?description,
      'disableStrictTypeValidation': ?disableStrictTypeValidation,
      'errorCatcherId': ?errorCatcherId,
      'externalTaskType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoTaskConfigExternalTaskType,
            String
          >(externalTaskType, (value) => value.wireValue),
      'failurePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoFailurePolicy,
            Map<String, dynamic>
          >(failurePolicy, (value) => value.toMap()),
      'incomingEdgeCount': ?incomingEdgeCount,
      'jsonValidationOption':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoTaskConfigJsonValidationOption,
            String
          >(jsonValidationOption, (value) => value.wireValue),
      'label': ?label,
      'lastModifiedTime': ?lastModifiedTime,
      'nextTasks':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnterpriseCrmEventbusProtoNextTask>,
            List<Map<String, dynamic>>
          >(
            nextTasks,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoNextTask,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nextTasksExecutionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoTaskConfigNextTasksExecutionPolicy,
            String
          >(nextTasksExecutionPolicy, (value) => value.wireValue),
      'parameters': ?parameters,
      'position':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoCoordinate,
            Map<String, dynamic>
          >(position, (value) => value.toMap()),
      'precondition': ?precondition,
      'preconditionLabel': ?preconditionLabel,
      'rollbackStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoRollbackStrategy,
            Map<String, dynamic>
          >(rollbackStrategy, (value) => value.toMap()),
      'successPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoSuccessPolicy,
            Map<String, dynamic>
          >(successPolicy, (value) => value.toMap()),
      'synchronousCallFailurePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoFailurePolicy,
            Map<String, dynamic>
          >(synchronousCallFailurePolicy, (value) => value.toMap()),
      'taskEntity':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoTaskEntity,
            Map<String, dynamic>
          >(taskEntity, (value) => value.toMap()),
      'taskExecutionStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoTaskConfigTaskExecutionStrategy,
            String
          >(taskExecutionStrategy, (value) => value.wireValue),
      'taskName': ?taskName,
      'taskNumber': ?taskNumber,
      'taskSpec': ?taskSpec,
      'taskTemplateName': ?taskTemplateName,
      'taskType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoTaskConfigTaskType,
            String
          >(taskType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertConfigs: pulumi.decodeOptionalInput(
        map['alertConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoTaskAlertConfig.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      creatorEmail: pulumi.decodeOptionalInput(
        map['creatorEmail'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableStrictTypeValidation: pulumi.decodeOptionalInput(
        map['disableStrictTypeValidation'],
        pulumi.decodeBool,
      ),
      errorCatcherId: pulumi.decodeOptionalInput(
        map['errorCatcherId'],
        pulumi.decodeString,
      ),
      externalTaskType: pulumi.decodeEnumOptionalInput(
        map['externalTaskType'],
        EnterpriseCrmFrontendsEventbusProtoTaskConfigExternalTaskType.fromValue,
      ),
      failurePolicy: pulumi.decodeOptionalObjectInput(
        map['failurePolicy'],
        EnterpriseCrmEventbusProtoFailurePolicy.fromMap,
      ),
      incomingEdgeCount: pulumi.decodeOptionalInput(
        map['incomingEdgeCount'],
        pulumi.decodeInt,
      ),
      jsonValidationOption: pulumi.decodeEnumOptionalInput(
        map['jsonValidationOption'],
        EnterpriseCrmFrontendsEventbusProtoTaskConfigJsonValidationOption
            .fromValue,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      nextTasks: pulumi.decodeOptionalInput(
        map['nextTasks'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoNextTask.fromMap,
        ),
      ),
      nextTasksExecutionPolicy: pulumi.decodeEnumOptionalInput(
        map['nextTasksExecutionPolicy'],
        EnterpriseCrmFrontendsEventbusProtoTaskConfigNextTasksExecutionPolicy
            .fromValue,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      position: pulumi.decodeOptionalObjectInput(
        map['position'],
        EnterpriseCrmEventbusProtoCoordinate.fromMap,
      ),
      precondition: pulumi.decodeOptionalInput(
        map['precondition'],
        pulumi.decodeString,
      ),
      preconditionLabel: pulumi.decodeOptionalInput(
        map['preconditionLabel'],
        pulumi.decodeString,
      ),
      rollbackStrategy: pulumi.decodeOptionalObjectInput(
        map['rollbackStrategy'],
        EnterpriseCrmFrontendsEventbusProtoRollbackStrategy.fromMap,
      ),
      successPolicy: pulumi.decodeOptionalObjectInput(
        map['successPolicy'],
        EnterpriseCrmEventbusProtoSuccessPolicy.fromMap,
      ),
      synchronousCallFailurePolicy: pulumi.decodeOptionalObjectInput(
        map['synchronousCallFailurePolicy'],
        EnterpriseCrmEventbusProtoFailurePolicy.fromMap,
      ),
      taskEntity: pulumi.decodeOptionalObjectInput(
        map['taskEntity'],
        EnterpriseCrmFrontendsEventbusProtoTaskEntity.fromMap,
      ),
      taskExecutionStrategy: pulumi.decodeEnumOptionalInput(
        map['taskExecutionStrategy'],
        EnterpriseCrmFrontendsEventbusProtoTaskConfigTaskExecutionStrategy
            .fromValue,
      ),
      taskName: pulumi.decodeOptionalInput(
        map['taskName'],
        pulumi.decodeString,
      ),
      taskNumber: pulumi.decodeOptionalInput(
        map['taskNumber'],
        pulumi.decodeString,
      ),
      taskSpec: pulumi.decodeOptionalInput(
        map['taskSpec'],
        pulumi.decodeString,
      ),
      taskTemplateName: pulumi.decodeOptionalInput(
        map['taskTemplateName'],
        pulumi.decodeString,
      ),
      taskType: pulumi.decodeEnumOptionalInput(
        map['taskType'],
        EnterpriseCrmFrontendsEventbusProtoTaskConfigTaskType.fromValue,
      ),
    );
  }
}
