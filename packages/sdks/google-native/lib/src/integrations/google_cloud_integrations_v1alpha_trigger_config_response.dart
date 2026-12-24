// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_cloud_scheduler_config_response.dart';
import 'google_cloud_integrations_v1alpha_coordinate_response.dart';
import 'google_cloud_integrations_v1alpha_integration_alert_config_response.dart';
import 'google_cloud_integrations_v1alpha_next_task_response.dart';

/// Configuration detail of a trigger.
class const GoogleCloudIntegrationsV1alphaTriggerConfigResponse({
  /// Optional. An alert threshold configuration for the [trigger + client + integration] tuple. If these values are not specified in the trigger config, default values will be populated by the system. Note that there must be exactly one alert threshold configured per [client + trigger + integration] when published.
  required final pulumi.Input<
    List<GoogleCloudIntegrationsV1alphaIntegrationAlertConfigResponse>
  >
  alertConfig,

  /// Optional. Cloud Scheduler Trigger related metadata
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaCloudSchedulerConfigResponse
  >
  cloudSchedulerConfig,

  /// Optional. User-provided description intended to give additional business context about the task.
  required final pulumi.Input<String> description,

  /// Optional. Optional Error catcher id of the error catch flow which will be executed when execution error happens in the task
  required final pulumi.Input<String> errorCatcherId,

  /// Optional. The user created label for a particular trigger.
  required final pulumi.Input<String> label,

  /// Optional. Dictates how next tasks will be executed.
  required final pulumi.Input<String> nextTasksExecutionPolicy,

  /// Optional. Informs the front-end application where to draw this error catcher config on the UI.
  required final pulumi.Input<GoogleCloudIntegrationsV1alphaCoordinateResponse>
  position,

  /// Optional. Configurable properties of the trigger, not to be confused with integration parameters. E.g. "name" is a property for API triggers and "subscription" is a property for Pub/sub triggers.
  required final pulumi.Input<Map<String, String>> properties,

  /// Optional. Set of tasks numbers from where the integration execution is started by this trigger. If this is empty, then integration is executed with default start tasks. In the list of start tasks, none of two tasks can have direct ancestor-descendant relationships (i.e. in a same integration execution graph).
  required final pulumi.Input<
    List<GoogleCloudIntegrationsV1alphaNextTaskResponse>
  >
  startTasks,

  /// Optional. Name of the trigger. Example: "API Trigger", "Cloud Pub Sub Trigger" When set will be sent out to monitoring dashabord for tracking purpose.
  required final pulumi.Input<String> trigger,

  /// Optional. The backend trigger ID.
  required final pulumi.Input<String> triggerId,

  /// A number to uniquely identify each trigger config within the integration on UI.
  required final pulumi.Input<String> triggerNumber,

  /// Optional. Type of trigger
  required final pulumi.Input<String> triggerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertConfig':
          pulumi.Input.mapInputValue<
            List<GoogleCloudIntegrationsV1alphaIntegrationAlertConfigResponse>,
            List<Map<String, dynamic>>
          >(
            alertConfig,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaIntegrationAlertConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudSchedulerConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaCloudSchedulerConfigResponse,
            Map<String, dynamic>
          >(cloudSchedulerConfig, (value) => value.toMap()),
      'description': description,
      'errorCatcherId': errorCatcherId,
      'label': label,
      'nextTasksExecutionPolicy': nextTasksExecutionPolicy,
      'position':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaCoordinateResponse,
            Map<String, dynamic>
          >(position, (value) => value.toMap()),
      'properties': properties,
      'startTasks':
          pulumi.Input.mapInputValue<
            List<GoogleCloudIntegrationsV1alphaNextTaskResponse>,
            List<Map<String, dynamic>>
          >(
            startTasks,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaNextTaskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trigger': trigger,
      'triggerId': triggerId,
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
          GoogleCloudIntegrationsV1alphaIntegrationAlertConfigResponse.fromMap,
        ),
      ),
      cloudSchedulerConfig: pulumi.decodeObjectInput(
        map['cloudSchedulerConfig'],
        GoogleCloudIntegrationsV1alphaCloudSchedulerConfigResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      errorCatcherId: pulumi.decodeInput(
        map['errorCatcherId'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      nextTasksExecutionPolicy: pulumi.decodeInput(
        map['nextTasksExecutionPolicy'],
        pulumi.decodeString,
      ),
      position: pulumi.decodeObjectInput(
        map['position'],
        GoogleCloudIntegrationsV1alphaCoordinateResponse.fromMap,
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      startTasks: pulumi.decodeInput(
        map['startTasks'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaNextTaskResponse.fromMap,
        ),
      ),
      trigger: pulumi.decodeInput(map['trigger'], pulumi.decodeString),
      triggerId: pulumi.decodeInput(map['triggerId'], pulumi.decodeString),
      triggerNumber: pulumi.decodeInput(
        map['triggerNumber'],
        pulumi.decodeString,
      ),
      triggerType: pulumi.decodeInput(map['triggerType'], pulumi.decodeString),
    );
  }
}
