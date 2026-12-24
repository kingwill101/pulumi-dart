// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/object_reference.dart';

/// CronJobStatus represents the current state of a cron job.
class const CronJobStatusBatchV2alpha1({
  /// A list of pointers to currently running jobs.
  final pulumi.Input<List<ObjectReference>?>? active,

  /// Information when was the last time the job was successfully scheduled.
  final pulumi.Input<String?>? lastScheduleTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active':
          ?pulumi.Input.mapOptionalInputValue<
            List<ObjectReference>,
            List<Map<String, dynamic>>
          >(
            active,
            (value) =>
                pulumi.Input.encodeList<ObjectReference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'lastScheduleTime': ?lastScheduleTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(
        map['active'],
        (value) => pulumi.decodeObjectList(value, ObjectReference.fromMap),
      ),
      lastScheduleTime: pulumi.decodeOptionalInput(
        map['lastScheduleTime'],
        pulumi.decodeString,
      ),
    );
  }
}
