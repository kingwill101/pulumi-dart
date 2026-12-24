// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReservationResourceStatusReservationMaintenanceUpcomingGroupMaintenance({
  /// Indicates if the maintenance can be customer triggered.
  required final pulumi.Input<bool> canReschedule,

  /// The latest time for the planned maintenance window to start. This timestamp value is in RFC3339 text format.
  required final pulumi.Input<String> latestWindowStartTime,

  /// Indicates whether the UpcomingMaintenance will be triggered on VM shutdown.
  required final pulumi.Input<bool> maintenanceOnShutdown,

  /// The reasons for the maintenance. Only valid for vms.
  required final pulumi.Input<List<String>> maintenanceReasons,

  /// Status of the maintenance.
  required final pulumi.Input<String> maintenanceStatus,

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
      'latestWindowStartTime': latestWindowStartTime,
      'maintenanceOnShutdown': maintenanceOnShutdown,
      'maintenanceReasons': maintenanceReasons,
      'maintenanceStatus': maintenanceStatus,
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
      latestWindowStartTime: pulumi.decodeInput(
        map['latestWindowStartTime'],
        pulumi.decodeString,
      ),
      maintenanceOnShutdown: pulumi.decodeInput(
        map['maintenanceOnShutdown'],
        pulumi.decodeBool,
      ),
      maintenanceReasons: pulumi.decodeInput(
        map['maintenanceReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maintenanceStatus: pulumi.decodeInput(
        map['maintenanceStatus'],
        pulumi.decodeString,
      ),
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
