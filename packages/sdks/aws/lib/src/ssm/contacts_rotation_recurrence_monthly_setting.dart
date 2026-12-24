// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contacts_rotation_recurrence_monthly_setting_hand_off_time.dart';

class const ContactsRotationRecurrenceMonthlySetting({
  /// (Required) The day of the month when monthly recurring on-call rotations begin.
  required final pulumi.Input<int> dayOfMonth,

  /// (Required) The hand off time. See Hand Off Time for more details.
  final pulumi.Input<ContactsRotationRecurrenceMonthlySettingHandOffTime?>?
  handOffTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfMonth': dayOfMonth,
      'handOffTime':
          ?pulumi.Input.mapOptionalInputValue<
            ContactsRotationRecurrenceMonthlySettingHandOffTime,
            Map<String, dynamic>
          >(handOffTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfMonth: pulumi.decodeInput(map['dayOfMonth'], pulumi.decodeInt),
      handOffTime: pulumi.decodeOptionalObjectInput(
        map['handOffTime'],
        ContactsRotationRecurrenceMonthlySettingHandOffTime.fromMap,
      ),
    );
  }
}
