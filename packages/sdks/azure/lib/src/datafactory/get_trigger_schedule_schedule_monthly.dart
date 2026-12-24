// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTriggerScheduleScheduleMonthly({
  /// The occurrence of the specified day during the month.
  required final pulumi.Input<int> week,

  /// The day of the week on which the trigger runs.
  required final pulumi.Input<String> weekday,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'week': week, 'weekday': weekday};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      week: pulumi.decodeInput(map['week'], pulumi.decodeInt),
      weekday: pulumi.decodeInput(map['weekday'], pulumi.decodeString),
    );
  }
}
