// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'uptime_alert_notification_slack.dart';

class const UptimeAlertNotification({
  /// List of email addresses to sent notifications to.
  final pulumi.Input<List<String>?>? emails,
  final pulumi.Input<List<UptimeAlertNotificationSlack>?>? slacks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emails': ?emails,
      'slacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<UptimeAlertNotificationSlack>,
            List<Map<String, dynamic>>
          >(
            slacks,
            (value) =>
                pulumi.Input.encodeList<
                  UptimeAlertNotificationSlack,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emails: pulumi.decodeOptionalInput(
        map['emails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      slacks: pulumi.decodeOptionalInput(
        map['slacks'],
        (value) => pulumi.decodeObjectList(
          value,
          UptimeAlertNotificationSlack.fromMap,
        ),
      ),
    );
  }
}
