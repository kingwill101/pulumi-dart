// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_contacts_rotation_recurrence_monthly_setting_hand_off_time.dart';

class const GetContactsRotationRecurrenceMonthlySetting({
  required final pulumi.Input<int> dayOfMonth,
  required final pulumi.Input<
    List<GetContactsRotationRecurrenceMonthlySettingHandOffTime>
  >
  handOffTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfMonth': dayOfMonth,
      'handOffTimes':
          pulumi.Input.mapInputValue<
            List<GetContactsRotationRecurrenceMonthlySettingHandOffTime>,
            List<Map<String, dynamic>>
          >(
            handOffTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GetContactsRotationRecurrenceMonthlySettingHandOffTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfMonth: pulumi.decodeInput(map['dayOfMonth'], pulumi.decodeInt),
      handOffTimes: pulumi.decodeInput(
        map['handOffTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContactsRotationRecurrenceMonthlySettingHandOffTime.fromMap,
        ),
      ),
    );
  }
}
