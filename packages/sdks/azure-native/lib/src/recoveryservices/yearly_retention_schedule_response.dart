// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daily_retention_format_response.dart';
import 'retention_duration_response.dart';
import 'weekly_retention_format_response.dart';

/// Yearly retention schedule.
class const YearlyRetentionScheduleResponse({
  /// List of months of year of yearly retention policy.
  final pulumi.Input<List<String>?>? monthsOfYear,

  /// Retention duration of retention Policy.
  final pulumi.Input<RetentionDurationResponse?>? retentionDuration,

  /// Daily retention format for yearly retention policy.
  final pulumi.Input<DailyRetentionFormatResponse?>? retentionScheduleDaily,

  /// Retention schedule format for yearly retention policy.
  final pulumi.Input<String?>? retentionScheduleFormatType,

  /// Weekly retention format for yearly retention policy.
  final pulumi.Input<WeeklyRetentionFormatResponse?>? retentionScheduleWeekly,

  /// Retention times of retention policy.
  final pulumi.Input<List<String>?>? retentionTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monthsOfYear': ?monthsOfYear,
      'retentionDuration':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionDurationResponse,
            Map<String, dynamic>
          >(retentionDuration, (value) => value.toMap()),
      'retentionScheduleDaily':
          ?pulumi.Input.mapOptionalInputValue<
            DailyRetentionFormatResponse,
            Map<String, dynamic>
          >(retentionScheduleDaily, (value) => value.toMap()),
      'retentionScheduleFormatType': ?retentionScheduleFormatType,
      'retentionScheduleWeekly':
          ?pulumi.Input.mapOptionalInputValue<
            WeeklyRetentionFormatResponse,
            Map<String, dynamic>
          >(retentionScheduleWeekly, (value) => value.toMap()),
      'retentionTimes': ?retentionTimes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monthsOfYear: pulumi.decodeOptionalInput(
        map['monthsOfYear'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      retentionDuration: pulumi.decodeOptionalObjectInput(
        map['retentionDuration'],
        RetentionDurationResponse.fromMap,
      ),
      retentionScheduleDaily: pulumi.decodeOptionalObjectInput(
        map['retentionScheduleDaily'],
        DailyRetentionFormatResponse.fromMap,
      ),
      retentionScheduleFormatType: pulumi.decodeOptionalInput(
        map['retentionScheduleFormatType'],
        pulumi.decodeString,
      ),
      retentionScheduleWeekly: pulumi.decodeOptionalObjectInput(
        map['retentionScheduleWeekly'],
        WeeklyRetentionFormatResponse.fromMap,
      ),
      retentionTimes: pulumi.decodeOptionalInput(
        map['retentionTimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
