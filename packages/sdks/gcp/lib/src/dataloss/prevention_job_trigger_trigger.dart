// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_trigger_schedule.dart';

class const PreventionJobTriggerTrigger({
  /// For use with hybrid jobs. Jobs must be manually created and finished.
  final pulumi.Input<Map<String, dynamic>?>? manual,

  /// Schedule for triggered jobs
  /// Structure is documented below.
  final pulumi.Input<PreventionJobTriggerTriggerSchedule?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'manual': ?manual,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerTriggerSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manual: pulumi.decodeOptionalInput(
        map['manual'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        PreventionJobTriggerTriggerSchedule.fromMap,
      ),
    );
  }
}
