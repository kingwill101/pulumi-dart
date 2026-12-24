// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNotificationPolicyWebhooksListResult({
  /// Timestamp of when the webhook destination was created.
  required final pulumi.Input<String> createdAt,

  /// The unique identifier of a webhook
  required final pulumi.Input<String> id,

  /// Timestamp of the last time an attempt to dispatch a notification to this webhook failed.
  required final pulumi.Input<String> lastFailure,

  /// Timestamp of the last time Cloudflare was able to successfully dispatch a notification using this webhook.
  required final pulumi.Input<String> lastSuccess,

  /// The name of the webhook destination. This will be included in the request body when you receive a webhook notification.
  required final pulumi.Input<String> name,

  /// Optional secret that will be passed in the `cf-webhook-auth` header when dispatching generic webhook notifications or formatted for supported destinations. Secrets are not returned in any API response body.
  required final pulumi.Input<String> secret,

  /// Type of webhook endpoint.
  /// Available values: "datadog", "discord", "feishu", "gchat", "generic", "opsgenie", "slack", "splunk".
  required final pulumi.Input<String> type,

  /// The POST endpoint to call when dispatching a notification.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
      'lastFailure': lastFailure,
      'lastSuccess': lastSuccess,
      'name': name,
      'secret': secret,
      'type': type,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastFailure: pulumi.decodeInput(map['lastFailure'], pulumi.decodeString),
      lastSuccess: pulumi.decodeInput(map['lastSuccess'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
