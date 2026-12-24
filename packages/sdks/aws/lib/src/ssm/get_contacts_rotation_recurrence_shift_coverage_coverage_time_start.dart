// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetContactsRotationRecurrenceShiftCoverageCoverageTimeStart({
  required final pulumi.Input<int> hourOfDay,
  required final pulumi.Input<int> minuteOfHour,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hourOfDay': hourOfDay,
      'minuteOfHour': minuteOfHour,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hourOfDay: pulumi.decodeInput(map['hourOfDay'], pulumi.decodeInt),
      minuteOfHour: pulumi.decodeInput(map['minuteOfHour'], pulumi.decodeInt),
    );
  }
}
