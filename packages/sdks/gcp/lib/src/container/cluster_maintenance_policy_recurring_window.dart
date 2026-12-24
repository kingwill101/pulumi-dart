// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterMaintenancePolicyRecurringWindow({
  /// The end time of the exclusion window, in RFC3339 format. Exactly one of `endTime` and `exclusion_options.end_time_behavior` should be specified.
  required final pulumi.Input<String> endTime,

  /// Defines when the window recurs, using the [RFC5545](https://tools.ietf.org/html/rfc5545#section-3.8.5.3) RRULE format.
  ///
  /// Examples:
  /// ```
  /// maintenance_policy {
  /// recurring_maintenance_window {
  /// delay_until {
  /// day   = 1
  /// month = 8
  /// year  = 2019
  /// }
  /// window_start_time {
  /// hours   = 2
  /// minutes = 0
  /// seconds = 0
  /// }
  /// window_duration = "4h"
  /// recurrence      = "FREQ=DAILY"
  /// }
  /// }
  /// ```
  ///
  /// ```
  /// maintenance_policy {
  /// recurring_maintenance_window {
  /// delay_until {
  /// day   = 1
  /// month = 1
  /// year  = 2019
  /// }
  /// window_start_time {
  /// hours   = 9
  /// minutes = 0
  /// seconds = 0
  /// }
  /// window_duration = "8h"
  /// recurrence      = "FREQ=WEEKLY;BYDAY=MO,TU,WE,TH,FR"
  /// }
  /// }
  /// ```
  required final pulumi.Input<String> recurrence,

  /// The start time of the exclusion window, in RFC3339 format.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'recurrence': recurrence,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      recurrence: pulumi.decodeInput(map['recurrence'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
