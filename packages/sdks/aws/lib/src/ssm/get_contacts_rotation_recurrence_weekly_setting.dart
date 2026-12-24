// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_contacts_rotation_recurrence_weekly_setting_hand_off_time.dart';

class const GetContactsRotationRecurrenceWeeklySetting({
  required final pulumi.Input<String> dayOfWeek,
  required final pulumi.Input<
    List<GetContactsRotationRecurrenceWeeklySettingHandOffTime>
  >
  handOffTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'handOffTimes':
          pulumi.Input.mapInputValue<
            List<GetContactsRotationRecurrenceWeeklySettingHandOffTime>,
            List<Map<String, dynamic>>
          >(
            handOffTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GetContactsRotationRecurrenceWeeklySettingHandOffTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      handOffTimes: pulumi.decodeInput(
        map['handOffTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContactsRotationRecurrenceWeeklySettingHandOffTime.fromMap,
        ),
      ),
    );
  }
}
