// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spark_cluster_roles_worker_node_autoscale_recurrence_schedule.dart';

class const SparkClusterRolesWorkerNodeAutoscaleRecurrence({
  /// A list of `schedule` blocks as defined below.
  required final pulumi.Input<
    List<SparkClusterRolesWorkerNodeAutoscaleRecurrenceSchedule>
  >
  schedules,

  /// The time zone for the autoscale schedule times.
  required final pulumi.Input<String> timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schedules':
          pulumi.Input.mapInputValue<
            List<SparkClusterRolesWorkerNodeAutoscaleRecurrenceSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  SparkClusterRolesWorkerNodeAutoscaleRecurrenceSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timezone': timezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schedules: pulumi.decodeInput(
        map['schedules'],
        (value) => pulumi.decodeObjectList(
          value,
          SparkClusterRolesWorkerNodeAutoscaleRecurrenceSchedule.fromMap,
        ),
      ),
      timezone: pulumi.decodeInput(map['timezone'], pulumi.decodeString),
    );
  }
}
