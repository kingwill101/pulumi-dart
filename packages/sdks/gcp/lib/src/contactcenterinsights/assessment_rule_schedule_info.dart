// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssessmentRuleScheduleInfo({
  /// End time of the schedule. If not specified, will keep scheduling new
  /// pipelines for execution until the schedule is no longer active or deleted.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and
  /// up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? endTime,

  /// The groc expression.
  /// Format: `every number [synchronized]`
  /// Cron syntax is not supported.
  /// Time units can be: minutes, hours
  /// Synchronized is optional and indicates that the schedule should be
  /// synchronized to the start of the interval: every 5 minutes synchronized
  /// means 00:00, 00:05 ...
  /// Otherwise the start time is random within the interval.
  /// Example: `every 5 minutes`
  /// could be  00:02, 00:07, 00:12, ...
  final pulumi.Input<String?>? schedule,

  /// Start time of the schedule. If not specified, will start as soon as the
  /// schedule is created.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and
  /// up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? startTime,

  /// The timezone to use for the groc expression.
  /// If not specified, defaults to UTC.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'schedule': ?schedule,
      'startTime': ?startTime,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
