// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GlobalVMShutdownScheduleNotificationSettings({
  /// E-mail address to which the notification will be sent.
  final pulumi.Input<String?>? email,

  /// Whether to enable pre-shutdown notifications. Possible values are `true` and `false`.
  required final pulumi.Input<bool> enabled,

  /// Time in minutes between 15 and 120 before a shutdown event at which a notification will be sent. Defaults to `30`.
  final pulumi.Input<int?>? timeInMinutes,

  /// The webhook URL to which the notification will be sent.
  final pulumi.Input<String?>? webhookUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'enabled': enabled,
      'timeInMinutes': ?timeInMinutes,
      'webhookUrl': ?webhookUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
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
