// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNotificationPolicyWebhooks.
class const GetNotificationPolicyWebhooksResult({
  /// The account id
  final String? accountId,

  /// Timestamp of when the webhook destination was created.
  final String? createdAt,

  /// The unique identifier of a webhook
  final String? id,

  /// Timestamp of the last time an attempt to dispatch a notification to this webhook failed.
  final String? lastFailure,

  /// Timestamp of the last time Cloudflare was able to successfully dispatch a notification using this webhook.
  final String? lastSuccess,

  /// The name of the webhook destination. This will be included in the request body when you receive a webhook notification.
  final String? name,

  /// Optional secret that will be passed in the `cf-webhook-auth` header when dispatching generic webhook notifications or formatted for supported destinations. Secrets are not returned in any API response body.
  final String? secret,

  /// Type of webhook endpoint.
  /// Available values: "datadog", "discord", "feishu", "gchat", "generic", "opsgenie", "slack", "splunk".
  final String? type,

  /// The POST endpoint to call when dispatching a notification.
  final String? url,

  /// The unique identifier of a webhook
  final String? webhookId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'id': ?id,
      'lastFailure': ?lastFailure,
      'lastSuccess': ?lastSuccess,
      'name': ?name,
      'secret': ?secret,
      'type': ?type,
      'url': ?url,
      'webhookId': ?webhookId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastFailure: pulumi.decodeOptional(
        map['lastFailure'],
        pulumi.decodeString,
      ),
      lastSuccess: pulumi.decodeOptional(
        map['lastSuccess'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptional(map['secret'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
      webhookId: pulumi.decodeOptional(map['webhookId'], pulumi.decodeString),
    );
  }
}
