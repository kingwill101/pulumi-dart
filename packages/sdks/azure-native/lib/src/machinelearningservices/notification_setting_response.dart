// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_dev_ops_webhook_response.dart';

/// Configuration for notification.
class const NotificationSettingResponse({
  /// Send email notification to user on specified notification type
  final pulumi.Input<List<String>?>? emailOn,

  /// This is the email recipient list which has a limitation of 499 characters in total concat with comma separator
  final pulumi.Input<List<String>?>? emails,

  /// Send webhook callback to a service. Key is a user-provided name for the webhook.
  final pulumi.Input<Map<String, AzureDevOpsWebhookResponse>?>? webhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailOn': ?emailOn,
      'emails': ?emails,
      'webhooks':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, AzureDevOpsWebhookResponse>,
            Map<String, Map<String, dynamic>>
          >(
            webhooks,
            (value) =>
                pulumi.Input.encodeMapValues<
                  AzureDevOpsWebhookResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailOn: pulumi.decodeOptionalInput(
        map['emailOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emails: pulumi.decodeOptionalInput(
        map['emails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      webhooks: pulumi.decodeOptionalInput(
        map['webhooks'],
        (value) =>
            pulumi.decodeObjectMap(value, AzureDevOpsWebhookResponse.fromMap),
      ),
    );
  }
}
