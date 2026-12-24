// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_schedule_response.dart';

/// Definition of schedule parameters.
class const SUCSchedulePropertiesResponse({
  /// Gets or sets the advanced schedule.
  final pulumi.Input<AdvancedScheduleResponse?>? advancedSchedule,

  /// Gets or sets the creation time.
  final pulumi.Input<String?>? creationTime,

  /// Gets or sets the description.
  final pulumi.Input<String?>? description,

  /// Gets or sets the end time of the schedule.
  final pulumi.Input<String?>? expiryTime,

  /// Gets or sets the expiry time's offset in minutes.
  final pulumi.Input<double?>? expiryTimeOffsetMinutes,

  /// Gets or sets the frequency of the schedule.
  final pulumi.Input<String?>? frequency,

  /// Gets or sets the interval of the schedule.
  final pulumi.Input<double?>? interval,

  /// Gets or sets a value indicating whether this schedule is enabled.
  final pulumi.Input<bool?>? isEnabled,

  /// Gets or sets the last modified time.
  final pulumi.Input<String?>? lastModifiedTime,

  /// Gets or sets the next run time of the schedule.
  final pulumi.Input<String?>? nextRun,

  /// Gets or sets the next run time's offset in minutes.
  final pulumi.Input<double?>? nextRunOffsetMinutes,

  /// Gets or sets the start time of the schedule.
  final pulumi.Input<String?>? startTime,

  /// Gets the start time's offset in minutes.
  required final pulumi.Input<double> startTimeOffsetMinutes,

  /// Gets or sets the time zone of the schedule.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            AdvancedScheduleResponse,
            Map<String, dynamic>
          >(advancedSchedule, (value) => value.toMap()),
      'creationTime': ?creationTime,
      'description': ?description,
      'expiryTime': ?expiryTime,
      'expiryTimeOffsetMinutes': ?expiryTimeOffsetMinutes,
      'frequency': ?frequency,
      'interval': ?interval,
      'isEnabled': ?isEnabled,
      'lastModifiedTime': ?lastModifiedTime,
      'nextRun': ?nextRun,
      'nextRunOffsetMinutes': ?nextRunOffsetMinutes,
      'startTime': ?startTime,
      'startTimeOffsetMinutes': startTimeOffsetMinutes,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedSchedule: pulumi.decodeOptionalObjectInput(
        map['advancedSchedule'],
        AdvancedScheduleResponse.fromMap,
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
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      interval: pulumi.decodeOptionalInput(
        map['interval'],
        pulumi.decodeNumber,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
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
      startTimeOffsetMinutes: pulumi.decodeInput(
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
