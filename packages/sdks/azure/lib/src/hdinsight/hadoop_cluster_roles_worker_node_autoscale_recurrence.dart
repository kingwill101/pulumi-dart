// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hadoop_cluster_roles_worker_node_autoscale_recurrence_schedule.dart';

class const HadoopClusterRolesWorkerNodeAutoscaleRecurrence({
  /// A list of `schedule` blocks as defined below.
  required final pulumi.Input<
    List<HadoopClusterRolesWorkerNodeAutoscaleRecurrenceSchedule>
  >
  schedules,

  /// The time zone for the autoscale schedule times.
  required final pulumi.Input<String> timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schedules':
          pulumi.Input.mapInputValue<
            List<HadoopClusterRolesWorkerNodeAutoscaleRecurrenceSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  HadoopClusterRolesWorkerNodeAutoscaleRecurrenceSchedule,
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
          HadoopClusterRolesWorkerNodeAutoscaleRecurrenceSchedule.fromMap,
        ),
      ),
      timezone: pulumi.decodeInput(map['timezone'], pulumi.decodeString),
    );
  }
}
