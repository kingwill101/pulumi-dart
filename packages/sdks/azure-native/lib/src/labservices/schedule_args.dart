// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recurrence_pattern.dart';

/// {@template pulumi_labservices_schedule_args_doc}
/// The set of arguments for Schedule.
/// {@endtemplate}
/// {@macro pulumi_labservices_schedule_args_doc}
class const ScheduleArgs({
  /// The name of the lab that uniquely identifies it within containing lab plan. Used in resource URIs.
  required final pulumi.Input<String> labName,

  /// Notes for this schedule.
  final pulumi.Input<String?>? notes,

  /// The recurrence pattern of the scheduled actions.
  final pulumi.Input<RecurrencePattern?>? recurrencePattern,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the schedule that uniquely identifies it within containing lab. Used in resource URIs.
  final pulumi.Input<String?>? scheduleName,

  /// When lab user virtual machines will be started. Timestamp offsets will be ignored and timeZoneId is used instead.
  final pulumi.Input<String?>? startAt,

  /// When lab user virtual machines will be stopped. Timestamp offsets will be ignored and timeZoneId is used instead.
  required final pulumi.Input<String> stopAt,

  /// The IANA timezone id for the schedule.
  required final pulumi.Input<String> timeZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labName': labName,
      'notes': ?notes,
      'recurrencePattern':
          ?pulumi.Input.mapOptionalInputValue<
            RecurrencePattern,
            Map<String, dynamic>
          >(recurrencePattern, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'scheduleName': ?scheduleName,
      'startAt': ?startAt,
      'stopAt': stopAt,
      'timeZoneId': timeZoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      recurrencePattern: pulumi.decodeOptionalObjectInput(
        map['recurrencePattern'],
        RecurrencePattern.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scheduleName: pulumi.decodeOptionalInput(
        map['scheduleName'],
        pulumi.decodeString,
      ),
      startAt: pulumi.decodeOptionalInput(map['startAt'], pulumi.decodeString),
      stopAt: pulumi.decodeInput(map['stopAt'], pulumi.decodeString),
      timeZoneId: pulumi.decodeInput(map['timeZoneId'], pulumi.decodeString),
    );
  }
}
