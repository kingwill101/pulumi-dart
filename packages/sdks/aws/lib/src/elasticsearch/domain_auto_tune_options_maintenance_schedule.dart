// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_auto_tune_options_maintenance_schedule_duration.dart';

class const DomainAutoTuneOptionsMaintenanceSchedule({
  /// A cron expression specifying the recurrence pattern for an Auto-Tune maintenance schedule.
  required final pulumi.Input<String> cronExpressionForRecurrence,

  /// Configuration block for the duration of the Auto-Tune maintenance window. Detailed below.
  required final pulumi.Input<DomainAutoTuneOptionsMaintenanceScheduleDuration>
  duration,

  /// Date and time at which to start the Auto-Tune maintenance schedule in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  required final pulumi.Input<String> startAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cronExpressionForRecurrence': cronExpressionForRecurrence,
      'duration':
          pulumi.Input.mapInputValue<
            DomainAutoTuneOptionsMaintenanceScheduleDuration,
            Map<String, dynamic>
          >(duration, (value) => value.toMap()),
      'startAt': startAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cronExpressionForRecurrence: pulumi.decodeInput(
        map['cronExpressionForRecurrence'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeObjectInput(
        map['duration'],
        DomainAutoTuneOptionsMaintenanceScheduleDuration.fromMap,
      ),
      startAt: pulumi.decodeInput(map['startAt'], pulumi.decodeString),
    );
  }
}
