// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_retention_format.dart';
import 'month_of_year.dart';
import 'retention_duration.dart';
import 'weekly_retention_format.dart';

/// Yearly retention schedule.
class const YearlyRetentionSchedule({
  /// List of months of year of yearly retention policy.
  final pulumi.Input<List<MonthOfYear>?>? monthsOfYear,

  /// Retention duration of retention Policy.
  final pulumi.Input<RetentionDuration?>? retentionDuration,

  /// Daily retention format for yearly retention policy.
  final pulumi.Input<DailyRetentionFormat?>? retentionScheduleDaily,

  /// Retention schedule format for yearly retention policy.
  final pulumi.Input<dynamic>? retentionScheduleFormatType,

  /// Weekly retention format for yearly retention policy.
  final pulumi.Input<WeeklyRetentionFormat?>? retentionScheduleWeekly,

  /// Retention times of retention policy.
  final pulumi.Input<List<String>?>? retentionTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monthsOfYear':
          ?pulumi.Input.mapOptionalInputValue<List<MonthOfYear>, List<String>>(
            monthsOfYear,
            (value) => pulumi.Input.encodeList<MonthOfYear, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'retentionDuration':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionDuration,
            Map<String, dynamic>
          >(retentionDuration, (value) => value.toMap()),
      'retentionScheduleDaily':
          ?pulumi.Input.mapOptionalInputValue<
            DailyRetentionFormat,
            Map<String, dynamic>
          >(retentionScheduleDaily, (value) => value.toMap()),
      'retentionScheduleFormatType': ?retentionScheduleFormatType,
      'retentionScheduleWeekly':
          ?pulumi.Input.mapOptionalInputValue<
            WeeklyRetentionFormat,
            Map<String, dynamic>
          >(retentionScheduleWeekly, (value) => value.toMap()),
      'retentionTimes': ?retentionTimes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monthsOfYear: pulumi.decodeOptionalInput(
        map['monthsOfYear'],
        (value) => pulumi.decodeEnumList(value, MonthOfYear.fromValue),
      ),
      retentionDuration: pulumi.decodeOptionalObjectInput(
        map['retentionDuration'],
        RetentionDuration.fromMap,
      ),
      retentionScheduleDaily: pulumi.decodeOptionalObjectInput(
        map['retentionScheduleDaily'],
        DailyRetentionFormat.fromMap,
      ),
      retentionScheduleFormatType: pulumi.decodeOptionalInput(
        map['retentionScheduleFormatType'],
        (value) => value,
      ),
      retentionScheduleWeekly: pulumi.decodeOptionalObjectInput(
        map['retentionScheduleWeekly'],
        WeeklyRetentionFormat.fromMap,
      ),
      retentionTimes: pulumi.decodeOptionalInput(
        map['retentionTimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
