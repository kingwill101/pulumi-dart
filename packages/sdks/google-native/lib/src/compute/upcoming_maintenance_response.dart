// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upcoming_maintenance_time_window_response.dart';

/// Upcoming Maintenance notification information.
class const UpcomingMaintenanceResponse({
  /// Indicates if the maintenance can be customer triggered.
  required final pulumi.Input<bool> canReschedule,

  /// The date when the maintenance will take place. This value is in RFC3339 text format. DEPRECATED: Use window_start_time instead.
  required final pulumi.Input<String> date,

  /// The latest time for the planned maintenance window to start. This timestamp value is in RFC3339 text format.
  required final pulumi.Input<String> latestWindowStartTime,
  required final pulumi.Input<String> maintenanceStatus,

  /// The start time window of the maintenance disruption. DEPRECATED: Use window_start_time instead. TimeWindow is a container for two strings that represent timestamps in "yyyy-MM-dd'T'HH:mm:ssZ" text format.
  required final pulumi.Input<UpcomingMaintenanceTimeWindowResponse>
  startTimeWindow,

  /// The time when the maintenance will take place. This value is in RFC3339 text format. DEPRECATED: Use window_start_time instead.
  required final pulumi.Input<String> time,

  /// Defines the type of maintenance.
  required final pulumi.Input<String> type,

  /// The time by which the maintenance disruption will be completed. This timestamp value is in RFC3339 text format.
  required final pulumi.Input<String> windowEndTime,

  /// The current start time of the maintenance window. This timestamp value is in RFC3339 text format.
  required final pulumi.Input<String> windowStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canReschedule': canReschedule,
      'date': date,
      'latestWindowStartTime': latestWindowStartTime,
      'maintenanceStatus': maintenanceStatus,
      'startTimeWindow':
          pulumi.Input.mapInputValue<
            UpcomingMaintenanceTimeWindowResponse,
            Map<String, dynamic>
          >(startTimeWindow, (value) => value.toMap()),
      'time': time,
      'type': type,
      'windowEndTime': windowEndTime,
      'windowStartTime': windowStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canReschedule: pulumi.decodeInput(
        map['canReschedule'],
        pulumi.decodeBool,
      ),
      date: pulumi.decodeInput(map['date'], pulumi.decodeString),
      latestWindowStartTime: pulumi.decodeInput(
        map['latestWindowStartTime'],
        pulumi.decodeString,
      ),
      maintenanceStatus: pulumi.decodeInput(
        map['maintenanceStatus'],
        pulumi.decodeString,
      ),
      startTimeWindow: pulumi.decodeObjectInput(
        map['startTimeWindow'],
        UpcomingMaintenanceTimeWindowResponse.fromMap,
      ),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      windowEndTime: pulumi.decodeInput(
        map['windowEndTime'],
        pulumi.decodeString,
      ),
      windowStartTime: pulumi.decodeInput(
        map['windowStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
