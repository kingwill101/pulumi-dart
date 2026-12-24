// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'day_of_week.dart';
import 'retention_duration.dart';

/// Weekly retention schedule.
class const WeeklyRetentionSchedule({
  /// List of days of week for weekly retention policy.
  final pulumi.Input<List<DayOfWeek>?>? daysOfTheWeek,

  /// Retention duration of retention Policy.
  final pulumi.Input<RetentionDuration?>? retentionDuration,

  /// Retention times of retention policy.
  final pulumi.Input<List<String>?>? retentionTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfTheWeek':
          ?pulumi.Input.mapOptionalInputValue<List<DayOfWeek>, List<String>>(
            daysOfTheWeek,
            (value) => pulumi.Input.encodeList<DayOfWeek, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'retentionDuration':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionDuration,
            Map<String, dynamic>
          >(retentionDuration, (value) => value.toMap()),
      'retentionTimes': ?retentionTimes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfTheWeek: pulumi.decodeOptionalInput(
        map['daysOfTheWeek'],
        (value) => pulumi.decodeEnumList(value, DayOfWeek.fromValue),
      ),
      retentionDuration: pulumi.decodeOptionalObjectInput(
        map['retentionDuration'],
        RetentionDuration.fromMap,
      ),
      retentionTimes: pulumi.decodeOptionalInput(
        map['retentionTimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
