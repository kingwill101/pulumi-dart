// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscale_setting_notification_email.dart';
import 'autoscale_setting_notification_webhook.dart';

class const AutoscaleSettingNotification({
  /// A `email` block as defined below.
  final pulumi.Input<AutoscaleSettingNotificationEmail?>? email,

  /// One or more `webhook` blocks as defined below.
  final pulumi.Input<List<AutoscaleSettingNotificationWebhook>?>? webhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscaleSettingNotificationEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'webhooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutoscaleSettingNotificationWebhook>,
            List<Map<String, dynamic>>
          >(
            webhooks,
            (value) =>
                pulumi.Input.encodeList<
                  AutoscaleSettingNotificationWebhook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        AutoscaleSettingNotificationEmail.fromMap,
      ),
      webhooks: pulumi.decodeOptionalInput(
        map['webhooks'],
        (value) => pulumi.decodeObjectList(
          value,
          AutoscaleSettingNotificationWebhook.fromMap,
        ),
      ),
    );
  }
}
