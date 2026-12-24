// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Detail about the webhook object.
class const Webhook({
  /// A flag to instruct the backend service to rotate webhook secret.
  final pulumi.Input<bool?>? rotateWebhookSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rotateWebhookSecret': ?rotateWebhookSecret};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rotateWebhookSecret: pulumi.decodeOptionalInput(
        map['rotateWebhookSecret'],
        pulumi.decodeBool,
      ),
    );
  }
}
