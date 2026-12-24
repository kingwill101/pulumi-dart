// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retention_duration.dart';

/// Daily retention schedule.
class const DailyRetentionSchedule({
  /// Retention duration of retention Policy.
  final pulumi.Input<RetentionDuration?>? retentionDuration,

  /// Retention times of retention policy.
  final pulumi.Input<List<String>?>? retentionTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
