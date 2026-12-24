// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Detail about the webhook object.
class const WebhookResponse({
  /// A flag to instruct the backend service to rotate webhook secret.
  final pulumi.Input<bool?>? rotateWebhookSecret,

  /// Unique identifier for the webhook.
  required final pulumi.Input<String> webhookId,

  /// Time when the webhook secret was updated.
  required final pulumi.Input<String> webhookSecretUpdateTime,

  /// URL that gets invoked by the webhook.
  required final pulumi.Input<String> webhookUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rotateWebhookSecret': ?rotateWebhookSecret,
      'webhookId': webhookId,
      'webhookSecretUpdateTime': webhookSecretUpdateTime,
      'webhookUrl': webhookUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rotateWebhookSecret: pulumi.decodeOptionalInput(
        map['rotateWebhookSecret'],
        pulumi.decodeBool,
      ),
      webhookId: pulumi.decodeInput(map['webhookId'], pulumi.decodeString),
      webhookSecretUpdateTime: pulumi.decodeInput(
        map['webhookSecretUpdateTime'],
        pulumi.decodeString,
      ),
      webhookUrl: pulumi.decodeInput(map['webhookUrl'], pulumi.decodeString),
    );
  }
}
