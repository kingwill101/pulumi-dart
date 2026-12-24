// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'settings_email_notification_settings_custom_notification_behavior.dart';

class const SettingsEmailNotificationSettings({
  /// CustomNotificationBehavior provides granular control over email notification delivery. Allows admins to selectively enable/disable notifications for specific events and specific personas.
  /// Structure is documented below.
  final pulumi.Input<
    SettingsEmailNotificationSettingsCustomNotificationBehavior?
  >?
  customNotificationBehavior,

  /// This option indicates that all email notifications are disabled.
  final pulumi.Input<Map<String, dynamic>?>? disableAllNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customNotificationBehavior':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsEmailNotificationSettingsCustomNotificationBehavior,
            Map<String, dynamic>
          >(customNotificationBehavior, (value) => value.toMap()),
      'disableAllNotifications': ?disableAllNotifications,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customNotificationBehavior: pulumi.decodeOptionalObjectInput(
        map['customNotificationBehavior'],
        SettingsEmailNotificationSettingsCustomNotificationBehavior.fromMap,
      ),
      disableAllNotifications: pulumi.decodeOptionalInput(
        map['disableAllNotifications'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
