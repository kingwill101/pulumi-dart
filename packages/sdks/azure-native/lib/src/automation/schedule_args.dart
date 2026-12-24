// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_schedule.dart';

/// {@template pulumi_automation_schedule_args_doc}
/// The set of arguments for Schedule.
/// {@endtemplate}
/// {@macro pulumi_automation_schedule_args_doc}
class const ScheduleArgs({
  /// Gets or sets the AdvancedSchedule.
  final pulumi.Input<AdvancedSchedule?>? advancedSchedule,

  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// Gets or sets the description of the schedule.
  final pulumi.Input<String?>? description,

  /// Gets or sets the end time of the schedule.
  final pulumi.Input<String?>? expiryTime,

  /// Gets or sets the frequency of the schedule.
  required final pulumi.Input<dynamic> frequency,

  /// Gets or sets the interval of the schedule.
  final pulumi.Input<dynamic>? interval,

  /// Gets or sets the name of the Schedule.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The schedule name.
  final pulumi.Input<String?>? scheduleName,

  /// Gets or sets the start time of the schedule.
  required final pulumi.Input<String> startTime,

  /// Gets or sets the time zone of the schedule.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            AdvancedSchedule,
            Map<String, dynamic>
          >(advancedSchedule, (value) => value.toMap()),
      'automationAccountName': automationAccountName,
      'description': ?description,
      'expiryTime': ?expiryTime,
      'frequency': frequency,
      'interval': ?interval,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'scheduleName': ?scheduleName,
      'startTime': startTime,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedSchedule: pulumi.decodeOptionalObjectInput(
        map['advancedSchedule'],
        AdvancedSchedule.fromMap,
      ),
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
      frequency: pulumi.decodeInput(map['frequency'], (value) => value),
      interval: pulumi.decodeOptionalInput(map['interval'], (value) => value),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scheduleName: pulumi.decodeOptionalInput(
        map['scheduleName'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
