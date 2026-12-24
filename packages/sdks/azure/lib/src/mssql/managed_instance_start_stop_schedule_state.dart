// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_instance_start_stop_schedule_schedule.dart';

/// Input properties used for looking up and filtering ManagedInstanceStartStopSchedule resources.
class const ManagedInstanceStartStopScheduleState({
  /// Specifies the description of the schedule.
  final pulumi.Input<String?>? description,

  /// Specifies the ID of the Managed Instance. Changing this forces a new Sql Start Stop Managed Instance Schedule to be created.
  final pulumi.Input<String?>? managedInstanceId,

  /// Timestamp when the next action will be executed in the corresponding schedule time zone.
  final pulumi.Input<String?>? nextExecutionTime,

  /// Next action to be executed (Start or Stop).
  final pulumi.Input<String?>? nextRunAction,

  /// A `schedule` block as defined below.
  final pulumi.Input<List<ManagedInstanceStartStopScheduleSchedule>?>?
  schedules,

  /// Specifies the time zone of the schedule. Defaults to `UTC`.
  final pulumi.Input<String?>? timezoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'managedInstanceId': ?managedInstanceId,
      'nextExecutionTime': ?nextExecutionTime,
      'nextRunAction': ?nextRunAction,
      'schedules':
          ?pulumi.Input.mapOptionalInputValue<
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
      managedInstanceId: pulumi.decodeOptionalInput(
        map['managedInstanceId'],
        pulumi.decodeString,
      ),
      nextExecutionTime: pulumi.decodeOptionalInput(
        map['nextExecutionTime'],
        pulumi.decodeString,
      ),
      nextRunAction: pulumi.decodeOptionalInput(
        map['nextRunAction'],
        pulumi.decodeString,
      ),
      schedules: pulumi.decodeOptionalInput(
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
