// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/object_reference_patch.dart';

/// CronJobStatus represents the current state of a cron job.
class const CronJobStatusPatch({
  /// A list of pointers to currently running jobs.
  final pulumi.Input<List<ObjectReferencePatch>?>? active,

  /// Information when was the last time the job was successfully scheduled.
  final pulumi.Input<String?>? lastScheduleTime,

  /// Information when was the last time the job successfully completed.
  final pulumi.Input<String?>? lastSuccessfulTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active':
          ?pulumi.Input.mapOptionalInputValue<
            List<ObjectReferencePatch>,
            List<Map<String, dynamic>>
          >(
            active,
            (value) =>
                pulumi.Input.encodeList<
                  ObjectReferencePatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastScheduleTime': ?lastScheduleTime,
      'lastSuccessfulTime': ?lastSuccessfulTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(
        map['active'],
        (value) => pulumi.decodeObjectList(value, ObjectReferencePatch.fromMap),
      ),
      lastScheduleTime: pulumi.decodeOptionalInput(
        map['lastScheduleTime'],
        pulumi.decodeString,
      ),
      lastSuccessfulTime: pulumi.decodeOptionalInput(
        map['lastSuccessfulTime'],
        pulumi.decodeString,
      ),
    );
  }
}
