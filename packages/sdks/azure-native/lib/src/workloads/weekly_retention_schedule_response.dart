// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retention_duration_response.dart';

/// Weekly retention schedule.
class const WeeklyRetentionScheduleResponse({
  /// List of days of week for weekly retention policy.
  final pulumi.Input<List<String>?>? daysOfTheWeek,

  /// Retention duration of retention Policy.
  final pulumi.Input<RetentionDurationResponse?>? retentionDuration,

  /// Retention times of retention policy.
  final pulumi.Input<List<String>?>? retentionTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfTheWeek': ?daysOfTheWeek,
      'retentionDuration':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionDurationResponse,
            Map<String, dynamic>
          >(retentionDuration, (value) => value.toMap()),
      'retentionTimes': ?retentionTimes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfTheWeek: pulumi.decodeOptionalInput(
        map['daysOfTheWeek'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      retentionDuration: pulumi.decodeOptionalObjectInput(
        map['retentionDuration'],
        RetentionDurationResponse.fromMap,
      ),
      retentionTimes: pulumi.decodeOptionalInput(
        map['retentionTimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
