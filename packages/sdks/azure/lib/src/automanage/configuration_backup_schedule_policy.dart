// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationBackupSchedulePolicy({
  /// The schedule policy type of the backup policy. Possible value is `SimpleSchedulePolicy`. Defaults to `SimpleSchedulePolicy`.
  final pulumi.Input<String?>? schedulePolicyType,

  /// The schedule run days of the backup policy. Possible values are `Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday` and `Saturday`.
  final pulumi.Input<List<String>?>? scheduleRunDays,

  /// The schedule run frequency of the backup policy. Possible values are `Daily` and `Weekly`. Defaults to `Daily`.
  final pulumi.Input<String?>? scheduleRunFrequency,

  /// The schedule run times of the backup policy.
  final pulumi.Input<List<String>?>? scheduleRunTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schedulePolicyType': ?schedulePolicyType,
      'scheduleRunDays': ?scheduleRunDays,
      'scheduleRunFrequency': ?scheduleRunFrequency,
      'scheduleRunTimes': ?scheduleRunTimes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schedulePolicyType: pulumi.decodeOptionalInput(
        map['schedulePolicyType'],
        pulumi.decodeString,
      ),
      scheduleRunDays: pulumi.decodeOptionalInput(
        map['scheduleRunDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scheduleRunFrequency: pulumi.decodeOptionalInput(
        map['scheduleRunFrequency'],
        pulumi.decodeString,
      ),
      scheduleRunTimes: pulumi.decodeOptionalInput(
        map['scheduleRunTimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
