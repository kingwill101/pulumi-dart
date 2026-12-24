// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_monthly_occurrence.dart';

/// {@template pulumi_automation_schedule_schedule_args_doc}
/// The set of arguments for Schedule.
/// {@endtemplate}
/// {@macro pulumi_automation_schedule_schedule_args_doc}
class const ScheduleArgs({
  /// The name of the automation account in which the Schedule is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// A description for this Schedule.
  final pulumi.Input<String?>? description,

  /// The end time of the schedule.
  final pulumi.Input<String?>? expiryTime,

  /// The frequency of the schedule. - can be either `OneTime`, `Day`, `Hour`, `Week`, or `Month`.
  required final pulumi.Input<String> frequency,

  /// The number of `frequency`s between runs. Only valid when frequency is `Day`, `Hour`, `Week`, or `Month` and defaults to `1`.
  final pulumi.Input<int?>? interval,

  /// List of days of the month that the job should execute on. Must be between `1` and `31`. `-1` for last day of the month. Only valid when frequency is `Month`.
  final pulumi.Input<List<int>?>? monthDays,

  /// One `monthlyOccurrence` blocks as defined below to specifies occurrences of days within a month. Only valid when frequency is `Month`. The `monthlyOccurrence` block supports fields documented below.
  final pulumi.Input<ScheduleMonthlyOccurrence?>? monthlyOccurrence,

  /// Specifies the name of the Schedule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which the Schedule is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Start time of the schedule. Must be at least five minutes in the future. Defaults to seven minutes in the future from the time the resource is created.
  final pulumi.Input<String?>? startTime,

  /// The timezone of the start time. Defaults to `Etc/UTC`. For possible values see: &lt;https://docs.microsoft.com/en-us/rest/api/maps/timezone/gettimezoneenumwindows&gt;
  final pulumi.Input<String?>? timezone,

  /// List of days of the week that the job should execute on. Only valid when frequency is `Week`. Possible values are `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday` and `Sunday`.
  final pulumi.Input<List<String>?>? weekDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'description': ?description,
      'expiryTime': ?expiryTime,
      'frequency': frequency,
      'interval': ?interval,
      'monthDays': ?monthDays,
      'monthlyOccurrence':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleMonthlyOccurrence,
            Map<String, dynamic>
          >(monthlyOccurrence, (value) => value.toMap()),
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'startTime': ?startTime,
      'timezone': ?timezone,
      'weekDays': ?weekDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expiryTime: pulumi.decodeOptionalInput(
        map['expiryTime'],
        pulumi.decodeString,
      ),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      monthDays: pulumi.decodeOptionalInput(
        map['monthDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      monthlyOccurrence: pulumi.decodeOptionalObjectInput(
        map['monthlyOccurrence'],
        ScheduleMonthlyOccurrence.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
      weekDays: pulumi.decodeOptionalInput(
        map['weekDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
