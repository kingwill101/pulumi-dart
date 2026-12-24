// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerRecurrenceSchedule({
  /// Specifies a list of hours when the trigger should run. Valid values are between 0 and 23.
  final pulumi.Input<List<int>?>? atTheseHours,

  /// Specifies a list of minutes when the trigger should run. Valid values are between 0 and 59.
  final pulumi.Input<List<int>?>? atTheseMinutes,

  /// Specifies a list of days when the trigger should run. Valid values include `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`, and `Sunday`.
  final pulumi.Input<List<String>?>? onTheseDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'atTheseHours': ?atTheseHours,
      'atTheseMinutes': ?atTheseMinutes,
      'onTheseDays': ?onTheseDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      atTheseHours: pulumi.decodeOptionalInput(
        map['atTheseHours'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      atTheseMinutes: pulumi.decodeOptionalInput(
        map['atTheseMinutes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      onTheseDays: pulumi.decodeOptionalInput(
        map['onTheseDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
