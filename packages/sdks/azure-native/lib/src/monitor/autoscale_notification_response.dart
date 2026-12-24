// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_notification_response.dart';
import 'webhook_notification_response.dart';

/// Autoscale notification.
class const AutoscaleNotificationResponse({
  /// the email notification.
  final pulumi.Input<EmailNotificationResponse?>? email,

  /// the operation associated with the notification and its value must be "scale"
  required final pulumi.Input<String> operation,

  /// the collection of webhook notifications.
  final pulumi.Input<List<WebhookNotificationResponse>?>? webhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            EmailNotificationResponse,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'operation': operation,
      'webhooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebhookNotificationResponse>,
            List<Map<String, dynamic>>
          >(
            webhooks,
            (value) =>
                pulumi.Input.encodeList<
                  WebhookNotificationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        EmailNotificationResponse.fromMap,
      ),
      operation: pulumi.decodeInput(map['operation'], pulumi.decodeString),
      webhooks: pulumi.decodeOptionalInput(
        map['webhooks'],
        (value) =>
            pulumi.decodeObjectList(value, WebhookNotificationResponse.fromMap),
      ),
    );
  }
}
