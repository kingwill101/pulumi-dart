// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_notification_policy_webhooks_get_notification_policy_webhooks_args_doc}
/// Arguments for getNotificationPolicyWebhooks.
/// {@endtemplate}
/// {@macro pulumi_index_get_notification_policy_webhooks_get_notification_policy_webhooks_args_doc}
class const GetNotificationPolicyWebhooksArgs({
  /// The account id
  final pulumi.Input<String?>? accountId,

  /// The unique identifier of a webhook
  required final pulumi.Input<String> webhookId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'webhookId': webhookId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      webhookId: pulumi.decodeInput(map['webhookId'], pulumi.decodeString),
    );
  }
}
