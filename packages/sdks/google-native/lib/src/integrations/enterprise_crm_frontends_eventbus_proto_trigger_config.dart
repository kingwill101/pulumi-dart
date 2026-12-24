// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_cloud_scheduler_config.dart';
import 'enterprise_crm_eventbus_proto_coordinate.dart';
import 'enterprise_crm_eventbus_proto_next_task.dart';
import 'enterprise_crm_eventbus_proto_trigger_criteria.dart';
import 'enterprise_crm_eventbus_proto_workflow_alert_config.dart';
import 'enterprise_crm_frontends_eventbus_proto_trigger_config_next_tasks_execution_policy.dart';
import 'enterprise_crm_frontends_eventbus_proto_trigger_config_trigger_type.dart';

/// Configuration detail of a trigger. Next available id: 20
class const EnterpriseCrmFrontendsEventbusProtoTriggerConfig({
  /// An alert threshold configuration for the [trigger + client + workflow] tuple. If these values are not specified in the trigger config, default values will be populated by the system. Note that there must be exactly one alert threshold configured per [client + trigger + workflow] when published.
  final pulumi.Input<List<EnterpriseCrmEventbusProtoWorkflowAlertConfig>?>?
  alertConfig,
  final pulumi.Input<EnterpriseCrmEventbusProtoCloudSchedulerConfig?>?
  cloudSchedulerConfig,

  /// User-provided description intended to give more business context about the task.
  final pulumi.Input<String?>? description,

  /// The list of client ids which are enabled to execute the workflow using this trigger. In other words, these clients have the workflow execution privledges for this trigger. For API trigger, the client id in the incoming request is validated against the list of enabled clients. For non-API triggers, one workflow execution is triggered on behalf of each enabled client.
  required final pulumi.Input<List<String>> enabledClients,

  /// Optional Error catcher id of the error catch flow which will be executed when execution error happens in the task
  final pulumi.Input<String?>? errorCatcherId,

  /// The user created label for a particular trigger.
  final pulumi.Input<String?>? label,

  /// Dictates how next tasks will be executed.
  final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoTriggerConfigNextTasksExecutionPolicy?
  >?
  nextTasksExecutionPolicy,

  /// Optional. If set to true, any upcoming requests for this trigger config will be paused and the executions will be resumed later when the flag is reset. The workflow to which this trigger config belongs has to be in ACTIVE status for the executions to be paused or resumed.
  final pulumi.Input<bool?>? pauseWorkflowExecutions,

  /// Optional. Informs the front-end application where to draw this trigger config on the UI.
  final pulumi.Input<EnterpriseCrmEventbusProtoCoordinate?>? position,

  /// Configurable properties of the trigger, not to be confused with workflow parameters. E.g. "name" is a property for API triggers and "subscription" is a property for Cloud Pubsub triggers.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Set of tasks numbers from where the workflow execution is started by this trigger. If this is empty, then workflow is executed with default start tasks. In the list of start tasks, none of two tasks can have direct ancestor-descendant relationships (i.e. in a same workflow execution graph).
  final pulumi.Input<List<EnterpriseCrmEventbusProtoNextTask>?>? startTasks,

  /// Optional. When set, Eventbus will run the task specified in the trigger_criteria and validate the result using the trigger_criteria.condition, and only execute the workflow when result is true.
  final pulumi.Input<EnterpriseCrmEventbusProtoTriggerCriteria?>?
  triggerCriteria,

  /// The backend trigger ID.
  final pulumi.Input<String?>? triggerId,

  /// Optional. Name of the trigger This is added to identify the type of trigger. This is avoid the logic on triggerId to identify the trigger_type and push the same to monitoring.
  final pulumi.Input<String?>? triggerName,

  /// A number to uniquely identify each trigger config within the workflow on UI.
  required final pulumi.Input<String> triggerNumber,
  final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoTriggerConfigTriggerType?
  >?
  triggerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertConfig':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnterpriseCrmEventbusProtoWorkflowAlertConfig>,
            List<Map<String, dynamic>>
          >(
            alertConfig,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoWorkflowAlertConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudSchedulerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoCloudSchedulerConfig,
            Map<String, dynamic>
          >(cloudSchedulerConfig, (value) => value.toMap()),
      'description': ?description,
      'enabledClients': enabledClients,
      'errorCatcherId': ?errorCatcherId,
      'label': ?label,
      'nextTasksExecutionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoTriggerConfigNextTasksExecutionPolicy,
            String
          >(nextTasksExecutionPolicy, (value) => value.wireValue),
      'pauseWorkflowExecutions': ?pauseWorkflowExecutions,
      'position':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoCoordinate,
            Map<String, dynamic>
          >(position, (value) => value.toMap()),
      'properties': ?properties,
      'startTasks':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnterpriseCrmEventbusProtoNextTask>,
            List<Map<String, dynamic>>
          >(
            startTasks,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoNextTask,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggerCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoTriggerCriteria,
            Map<String, dynamic>
          >(triggerCriteria, (value) => value.toMap()),
      'triggerId': ?triggerId,
      'triggerName': ?triggerName,
      'triggerNumber': triggerNumber,
      'triggerType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoTriggerConfigTriggerType,
            String
          >(triggerType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertConfig: pulumi.decodeOptionalInput(
        map['alertConfig'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoWorkflowAlertConfig.fromMap,
        ),
      ),
      cloudSchedulerConfig: pulumi.decodeOptionalObjectInput(
        map['cloudSchedulerConfig'],
        EnterpriseCrmEventbusProtoCloudSchedulerConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabledClients: pulumi.decodeInput(
        map['enabledClients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      errorCatcherId: pulumi.decodeOptionalInput(
        map['errorCatcherId'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      nextTasksExecutionPolicy: pulumi.decodeEnumOptionalInput(
        map['nextTasksExecutionPolicy'],
        EnterpriseCrmFrontendsEventbusProtoTriggerConfigNextTasksExecutionPolicy
            .fromValue,
      ),
      pauseWorkflowExecutions: pulumi.decodeOptionalInput(
        map['pauseWorkflowExecutions'],
        pulumi.decodeBool,
      ),
      position: pulumi.decodeOptionalObjectInput(
        map['position'],
        EnterpriseCrmEventbusProtoCoordinate.fromMap,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      startTasks: pulumi.decodeOptionalInput(
        map['startTasks'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoNextTask.fromMap,
        ),
      ),
      triggerCriteria: pulumi.decodeOptionalObjectInput(
        map['triggerCriteria'],
        EnterpriseCrmEventbusProtoTriggerCriteria.fromMap,
      ),
      triggerId: pulumi.decodeOptionalInput(
        map['triggerId'],
        pulumi.decodeString,
      ),
      triggerName: pulumi.decodeOptionalInput(
        map['triggerName'],
        pulumi.decodeString,
      ),
      triggerNumber: pulumi.decodeInput(
        map['triggerNumber'],
        pulumi.decodeString,
      ),
      triggerType: pulumi.decodeEnumOptionalInput(
        map['triggerType'],
        EnterpriseCrmFrontendsEventbusProtoTriggerConfigTriggerType.fromValue,
      ),
    );
  }
}
