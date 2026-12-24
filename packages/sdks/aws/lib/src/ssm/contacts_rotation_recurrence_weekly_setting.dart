// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contacts_rotation_recurrence_weekly_setting_hand_off_time.dart';

class const ContactsRotationRecurrenceWeeklySetting({
  /// (Required) The day of the week when the shift coverage occurs.
  required final pulumi.Input<String> dayOfWeek,

  /// (Required) The hand off time. See Hand Off Time for more details.
  final pulumi.Input<ContactsRotationRecurrenceWeeklySettingHandOffTime?>?
  handOffTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'handOffTime':
          ?pulumi.Input.mapOptionalInputValue<
            ContactsRotationRecurrenceWeeklySettingHandOffTime,
            Map<String, dynamic>
          >(handOffTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      handOffTime: pulumi.decodeOptionalObjectInput(
        map['handOffTime'],
        ContactsRotationRecurrenceWeeklySettingHandOffTime.fromMap,
      ),
    );
  }
}
