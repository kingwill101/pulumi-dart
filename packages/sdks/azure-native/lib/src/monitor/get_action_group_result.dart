// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_role_receiver_response.dart';
import 'automation_runbook_receiver_response.dart';
import 'azure_app_push_receiver_response.dart';
import 'azure_function_receiver_response.dart';
import 'email_receiver_response.dart';
import 'event_hub_receiver_response.dart';
import 'incident_receiver_response.dart';
import 'itsm_receiver_response.dart';
import 'logic_app_receiver_response.dart';
import 'managed_service_identity_response.dart';
import 'sms_receiver_response.dart';
import 'system_data_response.dart';
import 'voice_receiver_response.dart';
import 'webhook_receiver_response.dart';

/// Result data returned by getActionGroup.
class GetActionGroupResult {
  /// The list of ARM role receivers that are part of this action group. Roles are Azure RBAC roles and only built-in roles are supported.
  final List<ArmRoleReceiverResponse>? armRoleReceivers;

  /// The list of AutomationRunbook receivers that are part of this action group.
  final List<AutomationRunbookReceiverResponse>? automationRunbookReceivers;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The list of AzureAppPush receivers that are part of this action group.
  final List<AzureAppPushReceiverResponse>? azureAppPushReceivers;

  /// The list of azure function receivers that are part of this action group.
  final List<AzureFunctionReceiverResponse>? azureFunctionReceivers;

  /// The list of email receivers that are part of this action group.
  final List<EmailReceiverResponse>? emailReceivers;

  /// Indicates whether this action group is enabled. If an action group is not enabled, then none of its receivers will receive communications.
  final bool? enabled;

  /// The list of event hub receivers that are part of this action group.
  final List<EventHubReceiverResponse>? eventHubReceivers;

  /// The short name of the action group. This will be used in SMS messages.
  final String? groupShortName;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The managed service identities assigned to this resource.
  final ManagedServiceIdentityResponse? identity;

  /// The list of incident receivers that are part of this action group.
  final List<IncidentReceiverResponse>? incidentReceivers;

  /// The list of ITSM receivers that are part of this action group.
  final List<ItsmReceiverResponse>? itsmReceivers;

  /// The geo-location where the resource lives
  final String? location;

  /// The list of logic app receivers that are part of this action group.
  final List<LogicAppReceiverResponse>? logicAppReceivers;

  /// The name of the resource
  final String? name;

  /// The list of SMS receivers that are part of this action group.
  final List<SmsReceiverResponse>? smsReceivers;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// The list of voice receivers that are part of this action group.
  final List<VoiceReceiverResponse>? voiceReceivers;

  /// The list of webhook receivers that are part of this action group.
  final List<WebhookReceiverResponse>? webhookReceivers;

  /// Creates a new [GetActionGroupResult].
  /// [armRoleReceivers] The list of ARM role receivers that are part of this action group. Roles are Azure RBAC roles and only built-in roles are supported.
  /// [automationRunbookReceivers] The list of AutomationRunbook receivers that are part of this action group.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [azureAppPushReceivers] The list of AzureAppPush receivers that are part of this action group.
  /// [azureFunctionReceivers] The list of azure function receivers that are part of this action group.
  /// [emailReceivers] The list of email receivers that are part of this action group.
  /// [enabled] Indicates whether this action group is enabled. If an action group is not enabled, then none of its receivers will receive communications.
  /// [eventHubReceivers] The list of event hub receivers that are part of this action group.
  /// [groupShortName] The short name of the action group. This will be used in SMS messages.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [identity] The managed service identities assigned to this resource.
  /// [incidentReceivers] The list of incident receivers that are part of this action group.
  /// [itsmReceivers] The list of ITSM receivers that are part of this action group.
  /// [location] The geo-location where the resource lives
  /// [logicAppReceivers] The list of logic app receivers that are part of this action group.
  /// [name] The name of the resource
  /// [smsReceivers] The list of SMS receivers that are part of this action group.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [voiceReceivers] The list of voice receivers that are part of this action group.
  /// [webhookReceivers] The list of webhook receivers that are part of this action group.
  new({
    this.armRoleReceivers,
    this.automationRunbookReceivers,
    this.azureApiVersion,
    this.azureAppPushReceivers,
    this.azureFunctionReceivers,
    this.emailReceivers,
    bool? enabled,
    this.eventHubReceivers,
    this.groupShortName,
    this.id,
    this.identity,
    this.incidentReceivers,
    this.itsmReceivers,
    this.location,
    this.logicAppReceivers,
    this.name,
    this.smsReceivers,
    this.systemData,
    this.tags,
    this.type,
    this.voiceReceivers,
    this.webhookReceivers,
  }) : enabled = enabled ?? true;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'armRoleReceivers': ?switch (armRoleReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ArmRoleReceiverResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'automationRunbookReceivers': ?switch (automationRunbookReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AutomationRunbookReceiverResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'azureAppPushReceivers': ?switch (azureAppPushReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AzureAppPushReceiverResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureFunctionReceivers': ?switch (azureFunctionReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AzureFunctionReceiverResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'emailReceivers': ?switch (emailReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EmailReceiverResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'enabled': ?enabled,
      'eventHubReceivers': ?switch (eventHubReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EventHubReceiverResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'groupShortName': ?groupShortName,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'incidentReceivers': ?switch (incidentReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            IncidentReceiverResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'itsmReceivers': ?switch (itsmReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ItsmReceiverResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'logicAppReceivers': ?switch (logicAppReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            LogicAppReceiverResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'smsReceivers': ?switch (smsReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SmsReceiverResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'voiceReceivers': ?switch (voiceReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VoiceReceiverResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'webhookReceivers': ?switch (webhookReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            WebhookReceiverResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      armRoleReceivers: pulumi.decodeOptional(
        map['armRoleReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, ArmRoleReceiverResponse.fromMap),
      ),
      automationRunbookReceivers: pulumi.decodeOptional(
        map['automationRunbookReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRunbookReceiverResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureAppPushReceivers: pulumi.decodeOptional(
        map['azureAppPushReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureAppPushReceiverResponse.fromMap,
        ),
      ),
      azureFunctionReceivers: pulumi.decodeOptional(
        map['azureFunctionReceivers'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFunctionReceiverResponse.fromMap,
        ),
      ),
      emailReceivers: pulumi.decodeOptional(
        map['emailReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, EmailReceiverResponse.fromMap),
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      eventHubReceivers: pulumi.decodeOptional(
        map['eventHubReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, EventHubReceiverResponse.fromMap),
      ),
      groupShortName: pulumi.decodeOptional(
        map['groupShortName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      incidentReceivers: pulumi.decodeOptional(
        map['incidentReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, IncidentReceiverResponse.fromMap),
      ),
      itsmReceivers: pulumi.decodeOptional(
        map['itsmReceivers'],
        (value) => pulumi.decodeObjectList(value, ItsmReceiverResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logicAppReceivers: pulumi.decodeOptional(
        map['logicAppReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, LogicAppReceiverResponse.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      smsReceivers: pulumi.decodeOptional(
        map['smsReceivers'],
        (value) => pulumi.decodeObjectList(value, SmsReceiverResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      voiceReceivers: pulumi.decodeOptional(
        map['voiceReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, VoiceReceiverResponse.fromMap),
      ),
      webhookReceivers: pulumi.decodeOptional(
        map['webhookReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, WebhookReceiverResponse.fromMap),
      ),
    );
  }
}
