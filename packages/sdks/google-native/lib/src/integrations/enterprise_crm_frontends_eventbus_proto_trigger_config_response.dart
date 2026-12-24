// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_cloud_scheduler_config_response.dart';
import 'enterprise_crm_eventbus_proto_coordinate_response.dart';
import 'enterprise_crm_eventbus_proto_next_task_response.dart';
import 'enterprise_crm_eventbus_proto_trigger_criteria_response.dart';
import 'enterprise_crm_eventbus_proto_workflow_alert_config_response.dart';

/// Configuration detail of a trigger. Next available id: 20
class const EnterpriseCrmFrontendsEventbusProtoTriggerConfigResponse({
  /// An alert threshold configuration for the [trigger + client + workflow] tuple. If these values are not specified in the trigger config, default values will be populated by the system. Note that there must be exactly one alert threshold configured per [client + trigger + workflow] when published.
  required final pulumi.Input<
    List<EnterpriseCrmEventbusProtoWorkflowAlertConfigResponse>
  >
  alertConfig,
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoCloudSchedulerConfigResponse
  >
  cloudSchedulerConfig,

  /// User-provided description intended to give more business context about the task.
  required final pulumi.Input<String> description,

  /// The list of client ids which are enabled to execute the workflow using this trigger. In other words, these clients have the workflow execution privledges for this trigger. For API trigger, the client id in the incoming request is validated against the list of enabled clients. For non-API triggers, one workflow execution is triggered on behalf of each enabled client.
  required final pulumi.Input<List<String>> enabledClients,

  /// Optional Error catcher id of the error catch flow which will be executed when execution error happens in the task
  required final pulumi.Input<String> errorCatcherId,

  /// The user created label for a particular trigger.
  required final pulumi.Input<String> label,

  /// Dictates how next tasks will be executed.
  required final pulumi.Input<String> nextTasksExecutionPolicy,

  /// Optional. If set to true, any upcoming requests for this trigger config will be paused and the executions will be resumed later when the flag is reset. The workflow to which this trigger config belongs has to be in ACTIVE status for the executions to be paused or resumed.
  required final pulumi.Input<bool> pauseWorkflowExecutions,

  /// Optional. Informs the front-end application where to draw this trigger config on the UI.
  required final pulumi.Input<EnterpriseCrmEventbusProtoCoordinateResponse>
  position,

  /// Configurable properties of the trigger, not to be confused with workflow parameters. E.g. "name" is a property for API triggers and "subscription" is a property for Cloud Pubsub triggers.
  required final pulumi.Input<Map<String, String>> properties,

  /// Set of tasks numbers from where the workflow execution is started by this trigger. If this is empty, then workflow is executed with default start tasks. In the list of start tasks, none of two tasks can have direct ancestor-descendant relationships (i.e. in a same workflow execution graph).
  required final pulumi.Input<List<EnterpriseCrmEventbusProtoNextTaskResponse>>
  startTasks,

  /// Optional. When set, Eventbus will run the task specified in the trigger_criteria and validate the result using the trigger_criteria.condition, and only execute the workflow when result is true.
  required final pulumi.Input<EnterpriseCrmEventbusProtoTriggerCriteriaResponse>
  triggerCriteria,

  /// The backend trigger ID.
  required final pulumi.Input<String> triggerId,

  /// Optional. Name of the trigger This is added to identify the type of trigger. This is avoid the logic on triggerId to identify the trigger_type and push the same to monitoring.
  required final pulumi.Input<String> triggerName,

  /// A number to uniquely identify each trigger config within the workflow on UI.
  required final pulumi.Input<String> triggerNumber,
  required final pulumi.Input<String> triggerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertConfig':
          pulumi.Input.mapInputValue<
            List<EnterpriseCrmEventbusProtoWorkflowAlertConfigResponse>,
            List<Map<String, dynamic>>
          >(
            alertConfig,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoWorkflowAlertConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudSchedulerConfig':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoCloudSchedulerConfigResponse,
            Map<String, dynamic>
          >(cloudSchedulerConfig, (value) => value.toMap()),
      'description': description,
      'enabledClients': enabledClients,
      'errorCatcherId': errorCatcherId,
      'label': label,
      'nextTasksExecutionPolicy': nextTasksExecutionPolicy,
      'pauseWorkflowExecutions': pauseWorkflowExecutions,
      'position':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoCoordinateResponse,
            Map<String, dynamic>
          >(position, (value) => value.toMap()),
      'properties': properties,
      'startTasks':
          pulumi.Input.mapInputValue<
            List<EnterpriseCrmEventbusProtoNextTaskResponse>,
            List<Map<String, dynamic>>
          >(
            startTasks,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoNextTaskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggerCriteria':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoTriggerCriteriaResponse,
            Map<String, dynamic>
          >(triggerCriteria, (value) => value.toMap()),
      'triggerId': triggerId,
      'triggerName': triggerName,
      'triggerNumber': triggerNumber,
      'triggerType': triggerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertConfig: pulumi.decodeInput(
        map['alertConfig'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoWorkflowAlertConfigResponse.fromMap,
        ),
      ),
      cloudSchedulerConfig: pulumi.decodeObjectInput(
        map['cloudSchedulerConfig'],
        EnterpriseCrmEventbusProtoCloudSchedulerConfigResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabledClients: pulumi.decodeInput(
        map['enabledClients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      errorCatcherId: pulumi.decodeInput(
        map['errorCatcherId'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      nextTasksExecutionPolicy: pulumi.decodeInput(
        map['nextTasksExecutionPolicy'],
        pulumi.decodeString,
      ),
      pauseWorkflowExecutions: pulumi.decodeInput(
        map['pauseWorkflowExecutions'],
        pulumi.decodeBool,
      ),
      position: pulumi.decodeObjectInput(
        map['position'],
        EnterpriseCrmEventbusProtoCoordinateResponse.fromMap,
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      startTasks: pulumi.decodeInput(
        map['startTasks'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoNextTaskResponse.fromMap,
        ),
      ),
      triggerCriteria: pulumi.decodeObjectInput(
        map['triggerCriteria'],
        EnterpriseCrmEventbusProtoTriggerCriteriaResponse.fromMap,
      ),
      triggerId: pulumi.decodeInput(map['triggerId'], pulumi.decodeString),
      triggerName: pulumi.decodeInput(map['triggerName'], pulumi.decodeString),
      triggerNumber: pulumi.decodeInput(
        map['triggerNumber'],
        pulumi.decodeString,
      ),
      triggerType: pulumi.decodeInput(map['triggerType'], pulumi.decodeString),
    );
  }
}
