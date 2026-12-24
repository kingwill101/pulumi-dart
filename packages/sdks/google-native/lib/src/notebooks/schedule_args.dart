// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_template.dart';
import 'schedule_state.dart';

/// {@template pulumi_notebooks_v1_schedule_args_doc}
/// The set of arguments for Schedule.
/// {@endtemplate}
/// {@macro pulumi_notebooks_v1_schedule_args_doc}
class const ScheduleArgs({
  /// Cron-tab formatted schedule by which the job will execute. Format: minute, hour, day of month, month, day of week, e.g. `0 0 * * WED` = every Wednesday More examples: https://crontab.guru/examples.html
  final pulumi.Input<String?>? cronSchedule,

  /// A brief description of this environment.
  final pulumi.Input<String?>? description,

  /// Notebook Execution Template corresponding to this schedule.
  final pulumi.Input<ExecutionTemplate?>? executionTemplate,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Required. User-defined unique ID of this schedule.
  required final pulumi.Input<String> scheduleId,
  final pulumi.Input<ScheduleState?>? state,

  /// Timezone on which the cron_schedule. The value of this field must be a time zone name from the tz database. TZ Database: https://en.wikipedia.org/wiki/List_of_tz_database_time_zones Note that some time zones include a provision for daylight savings time. The rules for daylight saving time are determined by the chosen tz. For UTC use the string "utc". If a time zone is not specified, the default will be in UTC (also known as GMT).
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cronSchedule': ?cronSchedule,
      'description': ?description,
      'executionTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            ExecutionTemplate,
            Map<String, dynamic>
          >(executionTemplate, (value) => value.toMap()),
      'location': ?location,
      'project': ?project,
      'scheduleId': scheduleId,
      'state': ?pulumi.Input.mapOptionalInputValue<ScheduleState, String>(
        state,
        (value) => value.wireValue,
      ),
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cronSchedule: pulumi.decodeOptionalInput(
        map['cronSchedule'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      executionTemplate: pulumi.decodeOptionalObjectInput(
        map['executionTemplate'],
        ExecutionTemplate.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      scheduleId: pulumi.decodeInput(map['scheduleId'], pulumi.decodeString),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        ScheduleState.fromValue,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
