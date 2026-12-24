// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_group_arm_role_receiver.dart';
import 'action_group_automation_runbook_receiver.dart';
import 'action_group_azure_app_push_receiver.dart';
import 'action_group_azure_function_receiver.dart';
import 'action_group_email_receiver.dart';
import 'action_group_event_hub_receiver.dart';
import 'action_group_itsm_receiver.dart';
import 'action_group_logic_app_receiver.dart';
import 'action_group_sms_receiver.dart';
import 'action_group_voice_receiver.dart';
import 'action_group_webhook_receiver.dart';

/// {@template pulumi_monitoring_action_group_action_group_args_doc}
/// The set of arguments for ActionGroup.
/// {@endtemplate}
/// {@macro pulumi_monitoring_action_group_action_group_args_doc}
class const ActionGroupArgs({
  /// One or more `armRoleReceiver` blocks as defined below.
  final pulumi.Input<List<ActionGroupArmRoleReceiver>?>? armRoleReceivers,

  /// One or more `automationRunbookReceiver` blocks as defined below.
  final pulumi.Input<List<ActionGroupAutomationRunbookReceiver>?>?
  automationRunbookReceivers,

  /// One or more `azureAppPushReceiver` blocks as defined below.
  final pulumi.Input<List<ActionGroupAzureAppPushReceiver>?>?
  azureAppPushReceivers,

  /// One or more `azureFunctionReceiver` blocks as defined below.
  final pulumi.Input<List<ActionGroupAzureFunctionReceiver>?>?
  azureFunctionReceivers,

  /// One or more `emailReceiver` blocks as defined below.
  final pulumi.Input<List<ActionGroupEmailReceiver>?>? emailReceivers,

  /// Whether this action group is enabled. If an action group is not enabled, then none of its receivers will receive communications. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// One or more `eventHubReceiver` blocks as defined below.
  final pulumi.Input<List<ActionGroupEventHubReceiver>?>? eventHubReceivers,

  /// One or more `itsmReceiver` blocks as defined below.
  final pulumi.Input<List<ActionGroupItsmReceiver>?>? itsmReceivers,

  /// The Azure Region where the Action Group should exist. Changing this forces a new Action Group to be created. Defaults to `global`.
  final pulumi.Input<String?>? location,

  /// One or more `logicAppReceiver` blocks as defined below.
  final pulumi.Input<List<ActionGroupLogicAppReceiver>?>? logicAppReceivers,

  /// The name of the Action Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the Action Group instance. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The short name of the action group. This will be used in SMS messages.
  required final pulumi.Input<String> shortName,

  /// One or more `smsReceiver` blocks as defined below.
  final pulumi.Input<List<ActionGroupSmsReceiver>?>? smsReceivers,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// One or more `voiceReceiver` blocks as defined below.
  final pulumi.Input<List<ActionGroupVoiceReceiver>?>? voiceReceivers,

  /// One or more `webhookReceiver` blocks as defined below.
  final pulumi.Input<List<ActionGroupWebhookReceiver>?>? webhookReceivers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'armRoleReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGroupArmRoleReceiver>,
            List<Map<String, dynamic>>
          >(
            armRoleReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGroupArmRoleReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'automationRunbookReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGroupAutomationRunbookReceiver>,
            List<Map<String, dynamic>>
          >(
            automationRunbookReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGroupAutomationRunbookReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'azureAppPushReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGroupAzureAppPushReceiver>,
            List<Map<String, dynamic>>
          >(
            azureAppPushReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGroupAzureAppPushReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'azureFunctionReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGroupAzureFunctionReceiver>,
            List<Map<String, dynamic>>
          >(
            azureFunctionReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGroupAzureFunctionReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'emailReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGroupEmailReceiver>,
            List<Map<String, dynamic>>
          >(
            emailReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGroupEmailReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'eventHubReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGroupEventHubReceiver>,
            List<Map<String, dynamic>>
          >(
            eventHubReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGroupEventHubReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'itsmReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGroupItsmReceiver>,
            List<Map<String, dynamic>>
          >(
            itsmReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGroupItsmReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'logicAppReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGroupLogicAppReceiver>,
            List<Map<String, dynamic>>
          >(
            logicAppReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGroupLogicAppReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'shortName': shortName,
      'smsReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGroupSmsReceiver>,
            List<Map<String, dynamic>>
          >(
            smsReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGroupSmsReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'voiceReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGroupVoiceReceiver>,
            List<Map<String, dynamic>>
          >(
            voiceReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGroupVoiceReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webhookReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGroupWebhookReceiver>,
            List<Map<String, dynamic>>
          >(
            webhookReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGroupWebhookReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      armRoleReceivers: pulumi.decodeOptionalInput(
        map['armRoleReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, ActionGroupArmRoleReceiver.fromMap),
      ),
      automationRunbookReceivers: pulumi.decodeOptionalInput(
        map['automationRunbookReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          ActionGroupAutomationRunbookReceiver.fromMap,
        ),
      ),
      azureAppPushReceivers: pulumi.decodeOptionalInput(
        map['azureAppPushReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          ActionGroupAzureAppPushReceiver.fromMap,
        ),
      ),
      azureFunctionReceivers: pulumi.decodeOptionalInput(
        map['azureFunctionReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          ActionGroupAzureFunctionReceiver.fromMap,
        ),
      ),
      emailReceivers: pulumi.decodeOptionalInput(
        map['emailReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, ActionGroupEmailReceiver.fromMap),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      eventHubReceivers: pulumi.decodeOptionalInput(
        map['eventHubReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, ActionGroupEventHubReceiver.fromMap),
      ),
      itsmReceivers: pulumi.decodeOptionalInput(
        map['itsmReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, ActionGroupItsmReceiver.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logicAppReceivers: pulumi.decodeOptionalInput(
        map['logicAppReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, ActionGroupLogicAppReceiver.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shortName: pulumi.decodeInput(map['shortName'], pulumi.decodeString),
      smsReceivers: pulumi.decodeOptionalInput(
        map['smsReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, ActionGroupSmsReceiver.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      voiceReceivers: pulumi.decodeOptionalInput(
        map['voiceReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, ActionGroupVoiceReceiver.fromMap),
      ),
      webhookReceivers: pulumi.decodeOptionalInput(
        map['webhookReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, ActionGroupWebhookReceiver.fromMap),
      ),
    );
  }
}
