// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_day_of_week.dart';

/// Set assessment schedule for SQL Server.
class const Schedule({
  /// Day of the week to run assessment.
  final pulumi.Input<AssessmentDayOfWeek?>? dayOfWeek,

  /// Enable or disable assessment schedule on SQL virtual machine.
  final pulumi.Input<bool?>? enable,

  /// Occurrence of the DayOfWeek day within a month to schedule assessment. Takes values: 1,2,3,4 and -1. Use -1 for last DayOfWeek day of the month
  final pulumi.Input<int?>? monthlyOccurrence,

  /// Time of the day in HH:mm format. Eg. 17:30
  final pulumi.Input<String?>? startTime,

  /// Number of weeks to schedule between 2 assessment runs. Takes value from 1-6
  final pulumi.Input<int?>? weeklyInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek':
          ?pulumi.Input.mapOptionalInputValue<AssessmentDayOfWeek, String>(
            dayOfWeek,
            (value) => value.wireValue,
          ),
      'enable': ?enable,
      'monthlyOccurrence': ?monthlyOccurrence,
      'startTime': ?startTime,
      'weeklyInterval': ?weeklyInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeEnumOptionalInput(
        map['dayOfWeek'],
        AssessmentDayOfWeek.fromValue,
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      monthlyOccurrence: pulumi.decodeOptionalInput(
        map['monthlyOccurrence'],
        pulumi.decodeInt,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      weeklyInterval: pulumi.decodeOptionalInput(
        map['weeklyInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
