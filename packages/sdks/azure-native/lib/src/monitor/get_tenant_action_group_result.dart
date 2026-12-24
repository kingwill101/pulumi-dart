// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_app_push_receiver_response.dart';
import 'email_receiver_response.dart';
import 'sms_receiver_response.dart';
import 'system_data_response.dart';
import 'voice_receiver_response.dart';
import 'webhook_receiver_tenant_action_group_response.dart';

/// Result data returned by getTenantActionGroup.
class GetTenantActionGroupResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The list of AzureAppPush receivers that are part of this tenant action group.
  final List<AzureAppPushReceiverResponse>? azureAppPushReceivers;

  /// The list of email receivers that are part of this tenant action group.
  final List<EmailReceiverResponse>? emailReceivers;

  /// Indicates whether this tenant action group is enabled. If a tenant action group is not enabled, then none of its receivers will receive communications.
  final bool? enabled;

  /// The short name of the action group. This will be used in SMS messages.
  final String? groupShortName;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// The list of SMS receivers that are part of this tenant action group.
  final List<SmsReceiverResponse>? smsReceivers;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// The list of voice receivers that are part of this tenant action group.
  final List<VoiceReceiverResponse>? voiceReceivers;

  /// The list of webhook receivers that are part of this tenant action group.
  final List<WebhookReceiverTenantActionGroupResponse>? webhookReceivers;

  /// Creates a new [GetTenantActionGroupResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [azureAppPushReceivers] The list of AzureAppPush receivers that are part of this tenant action group.
  /// [emailReceivers] The list of email receivers that are part of this tenant action group.
  /// [enabled] Indicates whether this tenant action group is enabled. If a tenant action group is not enabled, then none of its receivers will receive communications.
  /// [groupShortName] The short name of the action group. This will be used in SMS messages.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [smsReceivers] The list of SMS receivers that are part of this tenant action group.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [voiceReceivers] The list of voice receivers that are part of this tenant action group.
  /// [webhookReceivers] The list of webhook receivers that are part of this tenant action group.
  new({
    this.azureApiVersion,
    this.azureAppPushReceivers,
    this.emailReceivers,
    bool? enabled,
    this.groupShortName,
    this.id,
    this.location,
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
      'azureApiVersion': ?azureApiVersion,
      'azureAppPushReceivers': ?switch (azureAppPushReceivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AzureAppPushReceiverResponse,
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
      'groupShortName': ?groupShortName,
      'id': ?id,
      'location': ?location,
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
            WebhookReceiverTenantActionGroupResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      emailReceivers: pulumi.decodeOptional(
        map['emailReceivers'],
        (value) =>
            pulumi.decodeObjectList(value, EmailReceiverResponse.fromMap),
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      groupShortName: pulumi.decodeOptional(
        map['groupShortName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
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
        (value) => pulumi.decodeObjectList(
          value,
          WebhookReceiverTenantActionGroupResponse.fromMap,
        ),
      ),
    );
  }
}
