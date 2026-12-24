// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_action_group_arm_role_receiver.dart';
import 'get_action_group_automation_runbook_receiver.dart';
import 'get_action_group_azure_app_push_receiver.dart';
import 'get_action_group_azure_function_receiver.dart';
import 'get_action_group_email_receiver.dart';
import 'get_action_group_event_hub_receiver.dart';
import 'get_action_group_itsm_receiver.dart';
import 'get_action_group_logic_app_receiver.dart';
import 'get_action_group_sms_receiver.dart';
import 'get_action_group_voice_receiver.dart';
import 'get_action_group_webhook_receiver.dart';

/// Result data returned by getActionGroup.
class const GetActionGroupResult({
  /// One or more `armRoleReceiver` blocks as defined below.
  final List<GetActionGroupArmRoleReceiver>? armRoleReceivers,

  /// One or more `automationRunbookReceiver` blocks as defined below.
  final List<GetActionGroupAutomationRunbookReceiver>?
  automationRunbookReceivers,

  /// One or more `azureAppPushReceiver` blocks as defined below.
  final List<GetActionGroupAzureAppPushReceiver>? azureAppPushReceivers,

  /// One or more `azureFunctionReceiver` blocks as defined below.
  final List<GetActionGroupAzureFunctionReceiver>? azureFunctionReceivers,

  /// One or more `emailReceiver` blocks as defined below.
  final List<GetActionGroupEmailReceiver>? emailReceivers,

  /// Whether this action group is enabled.
  final bool? enabled,

  /// One or more `eventHubReceiver` blocks as defined below.
  final List<GetActionGroupEventHubReceiver>? eventHubReceivers,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// One or more `itsmReceiver` blocks as defined below.
  final List<GetActionGroupItsmReceiver>? itsmReceivers,

  /// One or more `logicAppReceiver` blocks as defined below.
  final List<GetActionGroupLogicAppReceiver>? logicAppReceivers,

  /// The name of the webhook receiver.
  final String? name,
  final String? resourceGroupName,

  /// The short name of the action group.
  final String? shortName,

  /// One or more `smsReceiver` blocks as defined below.
  final List<GetActionGroupSmsReceiver>? smsReceivers,

  /// One or more `voiceReceiver` blocks as defined below.
  final List<GetActionGroupVoiceReceiver>? voiceReceivers,

  /// One or more `webhookReceiver` blocks as defined below.
  final List<GetActionGroupWebhookReceiver>? webhookReceivers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'armRoleReceivers': ?switch (armRoleReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGroupArmRoleReceiver,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'automationRunbookReceivers': ?switch (automationRunbookReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGroupAutomationRunbookReceiver,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureAppPushReceivers': ?switch (azureAppPushReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGroupAzureAppPushReceiver,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureFunctionReceivers': ?switch (azureFunctionReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGroupAzureFunctionReceiver,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'emailReceivers': ?switch (emailReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGroupEmailReceiver,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'enabled': ?enabled,
      'eventHubReceivers': ?switch (eventHubReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGroupEventHubReceiver,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'itsmReceivers': ?switch (itsmReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGroupItsmReceiver,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'logicAppReceivers': ?switch (logicAppReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGroupLogicAppReceiver,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'shortName': ?shortName,
      'smsReceivers': ?switch (smsReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGroupSmsReceiver,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'voiceReceivers': ?switch (voiceReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGroupVoiceReceiver,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'webhookReceivers': ?switch (webhookReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGroupWebhookReceiver,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      armRoleReceivers: pulumi.decodeOptional(
        map['armRoleReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGroupArmRoleReceiver.fromMap,
        ),
      ),
      automationRunbookReceivers: pulumi.decodeOptional(
        map['automationRunbookReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGroupAutomationRunbookReceiver.fromMap,
        ),
      ),
      azureAppPushReceivers: pulumi.decodeOptional(
        map['azureAppPushReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGroupAzureAppPushReceiver.fromMap,
        ),
      ),
      azureFunctionReceivers: pulumi.decodeOptional(
        map['azureFunctionReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGroupAzureFunctionReceiver.fromMap,
        ),
      ),
      emailReceivers: pulumi.decodeOptional(
        map['emailReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, GetActionGroupEmailReceiver.fromMap),
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      eventHubReceivers: pulumi.decodeOptional(
        map['eventHubReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGroupEventHubReceiver.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      itsmReceivers: pulumi.decodeOptional(
        map['itsmReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, GetActionGroupItsmReceiver.fromMap),
      ),
      logicAppReceivers: pulumi.decodeOptional(
        map['logicAppReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGroupLogicAppReceiver.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shortName: pulumi.decodeOptional(map['shortName'], pulumi.decodeString),
      smsReceivers: pulumi.decodeOptional(
        map['smsReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, GetActionGroupSmsReceiver.fromMap),
      ),
      voiceReceivers: pulumi.decodeOptional(
        map['voiceReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, GetActionGroupVoiceReceiver.fromMap),
      ),
      webhookReceivers: pulumi.decodeOptional(
        map['webhookReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGroupWebhookReceiver.fromMap,
        ),
      ),
    );
  }
}
