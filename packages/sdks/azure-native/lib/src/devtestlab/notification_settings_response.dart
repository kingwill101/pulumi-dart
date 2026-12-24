// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Notification settings for a schedule.
class NotificationSettingsResponse {
  /// The email recipient to send notifications to (can be a list of semi-colon separated email addresses).
  final pulumi.Input<String?>? emailRecipient;

  /// The locale to use when sending a notification (fallback for unsupported languages is EN).
  final pulumi.Input<String?>? notificationLocale;

  /// If notifications are enabled for this schedule (i.e. Enabled, Disabled).
  final pulumi.Input<String?>? status;

  /// Time in minutes before event at which notification will be sent.
  final pulumi.Input<int?>? timeInMinutes;

  /// The webhook URL to which the notification will be sent.
  final pulumi.Input<String?>? webhookUrl;

  /// Creates a new [NotificationSettingsResponse].
  /// [emailRecipient] The email recipient to send notifications to (can be a list of semi-colon separated email addresses).
  /// [notificationLocale] The locale to use when sending a notification (fallback for unsupported languages is EN).
  /// [status] If notifications are enabled for this schedule (i.e. Enabled, Disabled).
  /// [timeInMinutes] Time in minutes before event at which notification will be sent.
  /// [webhookUrl] The webhook URL to which the notification will be sent.
  new({
    this.emailRecipient,
    this.notificationLocale,
    pulumi.Input<String?>? status,
    this.timeInMinutes,
    this.webhookUrl,
  }) : status = status ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailRecipient': ?emailRecipient,
      'notificationLocale': ?notificationLocale,
      'status': ?status,
      'timeInMinutes': ?timeInMinutes,
      'webhookUrl': ?webhookUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailRecipient: pulumi.decodeOptionalInput(
        map['emailRecipient'],
        pulumi.decodeString,
      ),
      notificationLocale: pulumi.decodeOptionalInput(
        map['notificationLocale'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeInMinutes: pulumi.decodeOptionalInput(
        map['timeInMinutes'],
        pulumi.decodeInt,
      ),
      webhookUrl: pulumi.decodeOptionalInput(
        map['webhookUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
