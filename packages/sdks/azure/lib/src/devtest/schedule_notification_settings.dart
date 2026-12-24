// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleNotificationSettings({
  /// The status of the notification. Possible values are `Enabled` and `Disabled`. Defaults to `Disabled`
  final pulumi.Input<String?>? status,

  /// Time in minutes before event at which notification will be sent.
  final pulumi.Input<int?>? timeInMinutes,

  /// The webhook URL to which the notification will be sent.
  final pulumi.Input<String?>? webhookUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': ?status,
      'timeInMinutes': ?timeInMinutes,
      'webhookUrl': ?webhookUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
