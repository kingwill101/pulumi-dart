// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_instance_start_stop_schedule_schedule.dart';

/// {@template pulumi_mssql_managed_instance_start_stop_schedule_managed_instance_start_stop_schedule_args_doc}
/// The set of arguments for ManagedInstanceStartStopSchedule.
/// {@endtemplate}
/// {@macro pulumi_mssql_managed_instance_start_stop_schedule_managed_instance_start_stop_schedule_args_doc}
class const ManagedInstanceStartStopScheduleArgs({
  /// Specifies the description of the schedule.
  final pulumi.Input<String?>? description,

  /// Specifies the ID of the Managed Instance. Changing this forces a new Sql Start Stop Managed Instance Schedule to be created.
  required final pulumi.Input<String> managedInstanceId,

  /// A `schedule` block as defined below.
  required final pulumi.Input<List<ManagedInstanceStartStopScheduleSchedule>>
  schedules,

  /// Specifies the time zone of the schedule. Defaults to `UTC`.
  final pulumi.Input<String?>? timezoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'managedInstanceId': managedInstanceId,
      'schedules':
          pulumi.Input.mapInputValue<
            List<ManagedInstanceStartStopScheduleSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedInstanceStartStopScheduleSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timezoneId': ?timezoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      managedInstanceId: pulumi.decodeInput(
        map['managedInstanceId'],
        pulumi.decodeString,
      ),
      schedules: pulumi.decodeInput(
        map['schedules'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedInstanceStartStopScheduleSchedule.fromMap,
        ),
      ),
      timezoneId: pulumi.decodeOptionalInput(
        map['timezoneId'],
        pulumi.decodeString,
      ),
    );
  }
}
