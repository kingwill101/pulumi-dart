// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWebhook.
class const GetWebhookResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// content type
  final String? contentType,

  /// webhook deliveryStatus
  final String? deliveryStatus,

  /// whether to enable ssl verification
  final String? enableSslVerification,

  /// under which event notification should be sent.
  final List<String>? events,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// webhook payload url
  final String? payloadUrl,

  /// Azure Resource Provisioning State
  final String? provisioningState,

  /// whether to send notification under any event.
  final String? sendAllEvents,

  /// Webhook status.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Tenant id.
  final String? tenantId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// whether to update webhookKey.
  final String? updateWebhookKey,

  /// Webhook id in database.
  final String? webhookId,

  /// webhook secret token. If not set, this field value is null; otherwise, please set a string value.
  final String? webhookKey,

  /// whether webhookKey is enabled.
  final String? webhookKeyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'contentType': ?contentType,
      'deliveryStatus': ?deliveryStatus,
      'enableSslVerification': ?enableSslVerification,
      'events': ?events,
      'id': ?id,
      'name': ?name,
      'payloadUrl': ?payloadUrl,
      'provisioningState': ?provisioningState,
      'sendAllEvents': ?sendAllEvents,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'tenantId': ?tenantId,
      'type': ?type,
      'updateWebhookKey': ?updateWebhookKey,
      'webhookId': ?webhookId,
      'webhookKey': ?webhookKey,
      'webhookKeyEnabled': ?webhookKeyEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      deliveryStatus: pulumi.decodeOptional(
        map['deliveryStatus'],
        pulumi.decodeString,
      ),
      enableSslVerification: pulumi.decodeOptional(
        map['enableSslVerification'],
        pulumi.decodeString,
      ),
      events: pulumi.decodeOptional(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      payloadUrl: pulumi.decodeOptional(map['payloadUrl'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sendAllEvents: pulumi.decodeOptional(
        map['sendAllEvents'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateWebhookKey: pulumi.decodeOptional(
        map['updateWebhookKey'],
        pulumi.decodeString,
      ),
      webhookId: pulumi.decodeOptional(map['webhookId'], pulumi.decodeString),
      webhookKey: pulumi.decodeOptional(map['webhookKey'], pulumi.decodeString),
      webhookKeyEnabled: pulumi.decodeOptional(
        map['webhookKeyEnabled'],
        pulumi.decodeString,
      ),
    );
  }
}
