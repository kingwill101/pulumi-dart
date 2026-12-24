// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_maintenance_policy_maintenance_window_recurring_time_window_window.dart';

class const InstanceMaintenancePolicyMaintenanceWindowRecurringTimeWindow({
  /// An RRULE with format RFC-5545 for how this window reccurs. They go on for the span of time between the start and end time. The only supported FREQ value is "WEEKLY". To have something repeat every weekday, use: "FREQ=WEEKLY;BYDAY=MO,TU,WE,TH,FR".
  required final pulumi.Input<String> recurrence,

  /// The window representing the start and end time of recurrences. This field ignores the date components of the provided timestamps. Only the time of day and duration between start and end time are relevant.
  /// Structure is documented below.
  required final pulumi.Input<
    InstanceMaintenancePolicyMaintenanceWindowRecurringTimeWindowWindow
  >
  window,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurrence': recurrence,
      'window':
          pulumi.Input.mapInputValue<
            InstanceMaintenancePolicyMaintenanceWindowRecurringTimeWindowWindow,
            Map<String, dynamic>
          >(window, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurrence: pulumi.decodeInput(map['recurrence'], pulumi.decodeString),
      window: pulumi.decodeObjectInput(
        map['window'],
        InstanceMaintenancePolicyMaintenanceWindowRecurringTimeWindowWindow
            .fromMap,
      ),
    );
  }
}
