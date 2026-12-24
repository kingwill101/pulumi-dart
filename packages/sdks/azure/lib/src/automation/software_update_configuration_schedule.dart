// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'software_update_configuration_schedule_monthly_occurrence.dart';

class const SoftwareUpdateConfigurationSchedule({
  /// List of days of the month that the job should execute on. Must be between `1` and `31`. `-1` for last day of the month. Only valid when frequency is `Month`.
  final pulumi.Input<List<int>?>? advancedMonthDays,

  /// List of days of the week that the job should execute on. Only valid when frequency is `Week`. Possible values include `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`, and `Sunday`.
  final pulumi.Input<List<String>?>? advancedWeekDays,
  final pulumi.Input<String?>? creationTime,

  /// A description for this Schedule.
  final pulumi.Input<String?>? description,

  /// The end time of the schedule.
  final pulumi.Input<String?>? expiryTime,

  /// The time offset in minutes for the expiry time.
  final pulumi.Input<double?>? expiryTimeOffsetMinutes,

  /// The frequency of the schedule. - can be either `OneTime`, `Day`, `Hour`, `Week`, or `Month`.
  required final pulumi.Input<String> frequency,

  /// The number of `frequency`s between runs. Only valid when frequency is `Day`, `Hour`, `Week`, or `Month`.
  final pulumi.Input<int?>? interval,

  /// Whether the schedule is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? isEnabled,
  final pulumi.Input<String?>? lastModifiedTime,

  /// List of `monthlyOccurrence` blocks as defined below to specifies occurrences of days within a month. Only valid when frequency is `Month`. The `monthlyOccurrence` block supports fields as defined below.
  final pulumi.Input<SoftwareUpdateConfigurationScheduleMonthlyOccurrence?>?
  monthlyOccurrence,
  final pulumi.Input<String?>? nextRun,

  /// The time offset in minutes for the next run time.
  final pulumi.Input<double?>? nextRunOffsetMinutes,

  /// Start time of the schedule. Must be at least five minutes in the future. Defaults to seven minutes in the future from the time the resource is created.
  final pulumi.Input<String?>? startTime,

  /// The time offset in minutes for the start time.
  final pulumi.Input<double?>? startTimeOffsetMinutes,

  /// The timezone of the start time. Defaults to `Etc/UTC`. For possible values see: &lt;https://docs.microsoft.com/en-us/rest/api/maps/timezone/gettimezoneenumwindows&gt;
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedMonthDays': ?advancedMonthDays,
      'advancedWeekDays': ?advancedWeekDays,
      'creationTime': ?creationTime,
      'description': ?description,
      'expiryTime': ?expiryTime,
      'expiryTimeOffsetMinutes': ?expiryTimeOffsetMinutes,
      'frequency': frequency,
      'interval': ?interval,
      'isEnabled': ?isEnabled,
      'lastModifiedTime': ?lastModifiedTime,
      'monthlyOccurrence':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareUpdateConfigurationScheduleMonthlyOccurrence,
            Map<String, dynamic>
          >(monthlyOccurrence, (value) => value.toMap()),
      'nextRun': ?nextRun,
      'nextRunOffsetMinutes': ?nextRunOffsetMinutes,
      'startTime': ?startTime,
      'startTimeOffsetMinutes': ?startTimeOffsetMinutes,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedMonthDays: pulumi.decodeOptionalInput(
        map['advancedMonthDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      advancedWeekDays: pulumi.decodeOptionalInput(
        map['advancedWeekDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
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
      expiryTimeOffsetMinutes: pulumi.decodeOptionalInput(
        map['expiryTimeOffsetMinutes'],
        pulumi.decodeNumber,
      ),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      monthlyOccurrence: pulumi.decodeOptionalObjectInput(
        map['monthlyOccurrence'],
        SoftwareUpdateConfigurationScheduleMonthlyOccurrence.fromMap,
      ),
      nextRun: pulumi.decodeOptionalInput(map['nextRun'], pulumi.decodeString),
      nextRunOffsetMinutes: pulumi.decodeOptionalInput(
        map['nextRunOffsetMinutes'],
        pulumi.decodeNumber,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      startTimeOffsetMinutes: pulumi.decodeOptionalInput(
        map['startTimeOffsetMinutes'],
        pulumi.decodeNumber,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
