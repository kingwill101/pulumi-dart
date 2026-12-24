// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_notification.dart';
import 'operation_type.dart';
import 'webhook_notification.dart';

/// Autoscale notification.
class const AutoscaleNotification({
  /// the email notification.
  final pulumi.Input<EmailNotification?>? email,

  /// the operation associated with the notification and its value must be "scale"
  required final pulumi.Input<OperationType> operation,

  /// the collection of webhook notifications.
  final pulumi.Input<List<WebhookNotification>?>? webhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            EmailNotification,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'operation': pulumi.Input.mapInputValue<OperationType, String>(
        operation,
        (value) => value.wireValue,
      ),
      'webhooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebhookNotification>,
            List<Map<String, dynamic>>
          >(
            webhooks,
            (value) =>
                pulumi.Input.encodeList<
                  WebhookNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        EmailNotification.fromMap,
      ),
      operation: pulumi.decodeEnumInput(
        map['operation'],
        OperationType.fromValue,
      ),
      webhooks: pulumi.decodeOptionalInput(
        map['webhooks'],
        (value) => pulumi.decodeObjectList(value, WebhookNotification.fromMap),
      ),
    );
  }
}
