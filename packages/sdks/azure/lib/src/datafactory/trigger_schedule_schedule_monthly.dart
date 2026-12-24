// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerScheduleScheduleMonthly({
  /// The occurrence of the specified day during the month. For example, a `monthly` property with `weekday` and `week` values of `Sunday, -1` means the last Sunday of the month.
  final pulumi.Input<int?>? week,

  /// The day of the week on which the trigger runs. For example, a `monthly` property with a `weekday` value of `Sunday` means every Sunday of the month.
  required final pulumi.Input<String> weekday,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'week': ?week, 'weekday': weekday};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      week: pulumi.decodeOptionalInput(map['week'], pulumi.decodeInt),
      weekday: pulumi.decodeInput(map['weekday'], pulumi.decodeString),
    );
  }
}
