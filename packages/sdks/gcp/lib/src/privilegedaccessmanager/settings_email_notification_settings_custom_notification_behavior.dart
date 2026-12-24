// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'settings_email_notification_settings_custom_notification_behavior_admin_notifications.dart';
import 'settings_email_notification_settings_custom_notification_behavior_approver_notifications.dart';
import 'settings_email_notification_settings_custom_notification_behavior_requester_notifications.dart';

class const SettingsEmailNotificationSettingsCustomNotificationBehavior({
  /// Email notifications specific to Requesters.
  /// Structure is documented below.
  final pulumi.Input<
    SettingsEmailNotificationSettingsCustomNotificationBehaviorAdminNotifications?
  >?
  adminNotifications,

  /// Email notifications specific to Approvers.
  /// Structure is documented below.
  final pulumi.Input<
    SettingsEmailNotificationSettingsCustomNotificationBehaviorApproverNotifications?
  >?
  approverNotifications,

  /// Email notifications specific to Requesters.
  /// Structure is documented below.
  final pulumi.Input<
    SettingsEmailNotificationSettingsCustomNotificationBehaviorRequesterNotifications?
  >?
  requesterNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsEmailNotificationSettingsCustomNotificationBehaviorAdminNotifications,
            Map<String, dynamic>
          >(adminNotifications, (value) => value.toMap()),
      'approverNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsEmailNotificationSettingsCustomNotificationBehaviorApproverNotifications,
            Map<String, dynamic>
          >(approverNotifications, (value) => value.toMap()),
      'requesterNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsEmailNotificationSettingsCustomNotificationBehaviorRequesterNotifications,
            Map<String, dynamic>
          >(requesterNotifications, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminNotifications: pulumi.decodeOptionalObjectInput(
        map['adminNotifications'],
        SettingsEmailNotificationSettingsCustomNotificationBehaviorAdminNotifications
            .fromMap,
      ),
      approverNotifications: pulumi.decodeOptionalObjectInput(
        map['approverNotifications'],
        SettingsEmailNotificationSettingsCustomNotificationBehaviorApproverNotifications
            .fromMap,
      ),
      requesterNotifications: pulumi.decodeOptionalObjectInput(
        map['requesterNotifications'],
        SettingsEmailNotificationSettingsCustomNotificationBehaviorRequesterNotifications
            .fromMap,
      ),
    );
  }
}
