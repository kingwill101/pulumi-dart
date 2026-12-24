// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_auto_tune_option_maintenance_schedule_duration.dart';

class const GetDomainAutoTuneOptionMaintenanceSchedule({
  /// Cron expression for an Auto-Tune maintenance schedule.
  required final pulumi.Input<String> cronExpressionForRecurrence,

  /// Configuration block for the duration of the Auto-Tune maintenance window.
  required final pulumi.Input<
    List<GetDomainAutoTuneOptionMaintenanceScheduleDuration>
  >
  durations,

  /// Date and time at which the Auto-Tune maintenance schedule starts in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  required final pulumi.Input<String> startAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cronExpressionForRecurrence': cronExpressionForRecurrence,
      'durations':
          pulumi.Input.mapInputValue<
            List<GetDomainAutoTuneOptionMaintenanceScheduleDuration>,
            List<Map<String, dynamic>>
          >(
            durations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDomainAutoTuneOptionMaintenanceScheduleDuration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startAt': startAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cronExpressionForRecurrence: pulumi.decodeInput(
        map['cronExpressionForRecurrence'],
        pulumi.decodeString,
      ),
      durations: pulumi.decodeInput(
        map['durations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainAutoTuneOptionMaintenanceScheduleDuration.fromMap,
        ),
      ),
      startAt: pulumi.decodeInput(map['startAt'], pulumi.decodeString),
    );
  }
}
