// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NotificationPolicyWebhooks resources.
class const NotificationPolicyWebhooksState({
  /// The account id
  final pulumi.Input<String?>? accountId,

  /// Timestamp of when the webhook destination was created.
  final pulumi.Input<String?>? createdAt,

  /// Timestamp of the last time an attempt to dispatch a notification to this webhook failed.
  final pulumi.Input<String?>? lastFailure,

  /// Timestamp of the last time Cloudflare was able to successfully dispatch a notification using this webhook.
  final pulumi.Input<String?>? lastSuccess,

  /// The name of the webhook destination. This will be included in the request body when you receive a webhook notification.
  final pulumi.Input<String?>? name,

  /// Optional secret that will be passed in the `cf-webhook-auth` header when dispatching generic webhook notifications or formatted for supported destinations. Secrets are not returned in any API response body.
  final pulumi.Input<String?>? secret,

  /// Type of webhook endpoint.
  /// Available values: "datadog", "discord", "feishu", "gchat", "generic", "opsgenie", "slack", "splunk".
  final pulumi.Input<String?>? type,

  /// The POST endpoint to call when dispatching a notification.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'lastFailure': ?lastFailure,
      'lastSuccess': ?lastSuccess,
      'name': ?name,
      'secret': ?secret,
      'type': ?type,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      lastFailure: pulumi.decodeOptionalInput(
        map['lastFailure'],
        pulumi.decodeString,
      ),
      lastSuccess: pulumi.decodeOptionalInput(
        map['lastSuccess'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
