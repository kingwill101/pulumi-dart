// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_parameters_response.dart';

/// Specify the schedule in which the scheduled action is supposed to follow
class const ScheduledActionsScheduleResponse({
  /// The type of deadline the scheduled action is supposed to follow for the schedule. If no value is passed, it will default to InitiateAt.
  final pulumi.Input<String?>? deadlineType,

  /// The execution parameters the scheduled action is supposed to follow
  final pulumi.Input<ExecutionParametersResponse?>? executionParameters,

  /// The days of the month the scheduled action is supposed to run on. If empty, it means it will run on every day of the month.
  required final pulumi.Input<List<int>> requestedDaysOfTheMonth,

  /// The months the scheduled action is supposed to run on
  required final pulumi.Input<List<String>> requestedMonths,

  /// The week days the scheduled action is supposed to run on
  required final pulumi.Input<List<String>> requestedWeekDays,

  /// The time the scheduled action is supposed to run on
  required final pulumi.Input<String> scheduledTime,

  /// The timezone the scheduled time is specified on
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deadlineType': ?deadlineType,
      'executionParameters':
          ?pulumi.Input.mapOptionalInputValue<
            ExecutionParametersResponse,
            Map<String, dynamic>
          >(executionParameters, (value) => value.toMap()),
      'requestedDaysOfTheMonth': requestedDaysOfTheMonth,
      'requestedMonths': requestedMonths,
      'requestedWeekDays': requestedWeekDays,
      'scheduledTime': scheduledTime,
      'timeZone': timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deadlineType: pulumi.decodeOptionalInput(
        map['deadlineType'],
        pulumi.decodeString,
      ),
      executionParameters: pulumi.decodeOptionalObjectInput(
        map['executionParameters'],
        ExecutionParametersResponse.fromMap,
      ),
      requestedDaysOfTheMonth: pulumi.decodeInput(
        map['requestedDaysOfTheMonth'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      requestedMonths: pulumi.decodeInput(
        map['requestedMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requestedWeekDays: pulumi.decodeInput(
        map['requestedWeekDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scheduledTime: pulumi.decodeInput(
        map['scheduledTime'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}
