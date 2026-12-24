// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Scheduling configuration for a given alert processing rule.
class const ScheduleResponse({
  /// Scheduling effective from time. Date-Time in ISO-8601 format without timezone suffix.
  final pulumi.Input<String?>? effectiveFrom,

  /// Scheduling effective until time. Date-Time in ISO-8601 format without timezone suffix.
  final pulumi.Input<String?>? effectiveUntil,

  /// List of recurrences.
  final pulumi.Input<List<dynamic>?>? recurrences,

  /// Scheduling time zone.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveFrom': ?effectiveFrom,
      'effectiveUntil': ?effectiveUntil,
      'recurrences': ?recurrences,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveFrom: pulumi.decodeOptionalInput(
        map['effectiveFrom'],
        pulumi.decodeString,
      ),
      effectiveUntil: pulumi.decodeOptionalInput(
        map['effectiveUntil'],
        pulumi.decodeString,
      ),
      recurrences: pulumi.decodeOptionalInput(
        map['recurrences'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
