// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_role_receiver.dart';
import 'automation_runbook_receiver.dart';
import 'azure_function_receiver.dart';
import 'event_hub_receiver.dart';
import 'incident_receiver.dart';
import 'itsm_receiver.dart';
import 'logic_app_receiver.dart';
import 'managed_service_identity.dart';
import 'microsoft_common_azure_app_push_receiver.dart';
import 'microsoft_common_email_receiver.dart';
import 'microsoft_common_sms_receiver.dart';
import 'microsoft_common_voice_receiver.dart';
import 'webhook_receiver.dart';

/// {@template pulumi_monitor_action_group_args_doc}
/// The set of arguments for ActionGroup.
/// {@endtemplate}
/// {@macro pulumi_monitor_action_group_args_doc}
class ActionGroupArgs {
  /// The name of the action group.
  final pulumi.Input<String?>? actionGroupName;

  /// The list of ARM role receivers that are part of this action group. Roles are Azure RBAC roles and only built-in roles are supported.
  final pulumi.Input<List<ArmRoleReceiver>?>? armRoleReceivers;

  /// The list of AutomationRunbook receivers that are part of this action group.
  final pulumi.Input<List<AutomationRunbookReceiver>?>?
  automationRunbookReceivers;

  /// The list of AzureAppPush receivers that are part of this action group.
  final pulumi.Input<List<MicrosoftCommonAzureAppPushReceiver>?>?
  azureAppPushReceivers;

  /// The list of azure function receivers that are part of this action group.
  final pulumi.Input<List<AzureFunctionReceiver>?>? azureFunctionReceivers;

  /// The list of email receivers that are part of this action group.
  final pulumi.Input<List<MicrosoftCommonEmailReceiver>?>? emailReceivers;

  /// Indicates whether this action group is enabled. If an action group is not enabled, then none of its receivers will receive communications.
  final pulumi.Input<bool> enabled;

  /// The list of event hub receivers that are part of this action group.
  final pulumi.Input<List<EventHubReceiver>?>? eventHubReceivers;

  /// The short name of the action group. This will be used in SMS messages.
  final pulumi.Input<String> groupShortName;

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity;

  /// The list of incident receivers that are part of this action group.
  final pulumi.Input<List<IncidentReceiver>?>? incidentReceivers;

  /// The list of ITSM receivers that are part of this action group.
  final pulumi.Input<List<ItsmReceiver>?>? itsmReceivers;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// The list of logic app receivers that are part of this action group.
  final pulumi.Input<List<LogicAppReceiver>?>? logicAppReceivers;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// The list of SMS receivers that are part of this action group.
  final pulumi.Input<List<MicrosoftCommonSmsReceiver>?>? smsReceivers;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// The list of voice receivers that are part of this action group.
  final pulumi.Input<List<MicrosoftCommonVoiceReceiver>?>? voiceReceivers;

  /// The list of webhook receivers that are part of this action group.
  final pulumi.Input<List<WebhookReceiver>?>? webhookReceivers;

  /// Creates a new [ActionGroupArgs].
  /// [actionGroupName] The name of the action group.
  /// [armRoleReceivers] The list of ARM role receivers that are part of this action group. Roles are Azure RBAC roles and only built-in roles are supported.
  /// [automationRunbookReceivers] The list of AutomationRunbook receivers that are part of this action group.
  /// [azureAppPushReceivers] The list of AzureAppPush receivers that are part of this action group.
  /// [azureFunctionReceivers] The list of azure function receivers that are part of this action group.
  /// [emailReceivers] The list of email receivers that are part of this action group.
  /// [enabled] Indicates whether this action group is enabled. If an action group is not enabled, then none of its receivers will receive communications.
  /// [eventHubReceivers] The list of event hub receivers that are part of this action group.
  /// [groupShortName] The short name of the action group. This will be used in SMS messages.
  /// [identity] The managed service identities assigned to this resource.
  /// [incidentReceivers] The list of incident receivers that are part of this action group.
  /// [itsmReceivers] The list of ITSM receivers that are part of this action group.
  /// [location] The geo-location where the resource lives
  /// [logicAppReceivers] The list of logic app receivers that are part of this action group.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [smsReceivers] The list of SMS receivers that are part of this action group.
  /// [tags] Resource tags.
  /// [voiceReceivers] The list of voice receivers that are part of this action group.
  /// [webhookReceivers] The list of webhook receivers that are part of this action group.
  new({
    this.actionGroupName,
    this.armRoleReceivers,
    this.automationRunbookReceivers,
    this.azureAppPushReceivers,
    this.azureFunctionReceivers,
    this.emailReceivers,
    pulumi.Input<bool>? enabled,
    this.eventHubReceivers,
    required this.groupShortName,
    this.identity,
    this.incidentReceivers,
    this.itsmReceivers,
    this.location,
    this.logicAppReceivers,
    required this.resourceGroupName,
    this.smsReceivers,
    this.tags,
    this.voiceReceivers,
    this.webhookReceivers,
  }) : enabled = enabled ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroupName': ?actionGroupName,
      'armRoleReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ArmRoleReceiver>,
            List<Map<String, dynamic>>
          >(
            armRoleReceivers,
            (value) =>
                pulumi.Input.encodeList<ArmRoleReceiver, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'automationRunbookReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRunbookReceiver>,
            List<Map<String, dynamic>>
          >(
            automationRunbookReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRunbookReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'azureAppPushReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<MicrosoftCommonAzureAppPushReceiver>,
            List<Map<String, dynamic>>
          >(
            azureAppPushReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  MicrosoftCommonAzureAppPushReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'azureFunctionReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureFunctionReceiver>,
            List<Map<String, dynamic>>
          >(
            azureFunctionReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  AzureFunctionReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'emailReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<MicrosoftCommonEmailReceiver>,
            List<Map<String, dynamic>>
          >(
            emailReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  MicrosoftCommonEmailReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'eventHubReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventHubReceiver>,
            List<Map<String, dynamic>>
          >(
            eventHubReceivers,
            (value) =>
                pulumi.Input.encodeList<EventHubReceiver, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'groupShortName': groupShortName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'incidentReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<IncidentReceiver>,
            List<Map<String, dynamic>>
          >(
            incidentReceivers,
            (value) =>
                pulumi.Input.encodeList<IncidentReceiver, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'itsmReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ItsmReceiver>,
            List<Map<String, dynamic>>
          >(
            itsmReceivers,
            (value) =>
                pulumi.Input.encodeList<ItsmReceiver, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'logicAppReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<LogicAppReceiver>,
            List<Map<String, dynamic>>
          >(
            logicAppReceivers,
            (value) =>
                pulumi.Input.encodeList<LogicAppReceiver, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': resourceGroupName,
      'smsReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<MicrosoftCommonSmsReceiver>,
            List<Map<String, dynamic>>
          >(
            smsReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  MicrosoftCommonSmsReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'voiceReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<MicrosoftCommonVoiceReceiver>,
            List<Map<String, dynamic>>
          >(
            voiceReceivers,
            (value) =>
                pulumi.Input.encodeList<
                  MicrosoftCommonVoiceReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webhookReceivers':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebhookReceiver>,
            List<Map<String, dynamic>>
          >(
            webhookReceivers,
            (value) =>
                pulumi.Input.encodeList<WebhookReceiver, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroupName: pulumi.decodeOptionalInput(
        map['actionGroupName'],
        pulumi.decodeString,
      ),
      armRoleReceivers: pulumi.decodeOptionalInput(
        map['armRoleReceivers'],
        (value) => pulumi.decodeObjectList(value, ArmRoleReceiver.fromMap),
      ),
      automationRunbookReceivers: pulumi.decodeOptionalInput(
        map['automationRunbookReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, AutomationRunbookReceiver.fromMap),
      ),
      azureAppPushReceivers: pulumi.decodeOptionalInput(
        map['azureAppPushReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          MicrosoftCommonAzureAppPushReceiver.fromMap,
        ),
      ),
      azureFunctionReceivers: pulumi.decodeOptionalInput(
        map['azureFunctionReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, AzureFunctionReceiver.fromMap),
      ),
      emailReceivers: pulumi.decodeOptionalInput(
        map['emailReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          MicrosoftCommonEmailReceiver.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      eventHubReceivers: pulumi.decodeOptionalInput(
        map['eventHubReceivers'],
        (value) => pulumi.decodeObjectList(value, EventHubReceiver.fromMap),
      ),
      groupShortName: pulumi.decodeInput(
        map['groupShortName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      incidentReceivers: pulumi.decodeOptionalInput(
        map['incidentReceivers'],
        (value) => pulumi.decodeObjectList(value, IncidentReceiver.fromMap),
      ),
      itsmReceivers: pulumi.decodeOptionalInput(
        map['itsmReceivers'],
        (value) => pulumi.decodeObjectList(value, ItsmReceiver.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logicAppReceivers: pulumi.decodeOptionalInput(
        map['logicAppReceivers'],
        (value) => pulumi.decodeObjectList(value, LogicAppReceiver.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      smsReceivers: pulumi.decodeOptionalInput(
        map['smsReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, MicrosoftCommonSmsReceiver.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      voiceReceivers: pulumi.decodeOptionalInput(
        map['voiceReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          MicrosoftCommonVoiceReceiver.fromMap,
        ),
      ),
      webhookReceivers: pulumi.decodeOptionalInput(
        map['webhookReceivers'],
        (value) => pulumi.decodeObjectList(value, WebhookReceiver.fromMap),
      ),
    );
  }
}
