// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReservationResourceStatusReservationMaintenanceUpcomingGroupMaintenance({
  /// (Output)
  /// Indicates if the maintenance can be customer triggered.
  final pulumi.Input<bool?>? canReschedule,

  /// (Output)
  /// The latest time for the planned maintenance window to start. This timestamp value is in RFC3339 text format.
  final pulumi.Input<String?>? latestWindowStartTime,

  /// (Output)
  /// Indicates whether the UpcomingMaintenance will be triggered on VM shutdown.
  final pulumi.Input<bool?>? maintenanceOnShutdown,

  /// (Output)
  /// The reasons for the maintenance. Only valid for vms.
  final pulumi.Input<List<String>?>? maintenanceReasons,

  /// (Output)
  /// Status of the maintenance.
  final pulumi.Input<String?>? maintenanceStatus,

  /// (Output)
  /// Defines the type of maintenance.
  final pulumi.Input<String?>? type,

  /// (Output)
  /// The time by which the maintenance disruption will be completed. This timestamp value is in RFC3339 text format.
  final pulumi.Input<String?>? windowEndTime,

  /// (Output)
  /// The current start time of the maintenance window. This timestamp value is in RFC3339 text format.
  final pulumi.Input<String?>? windowStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canReschedule': ?canReschedule,
      'latestWindowStartTime': ?latestWindowStartTime,
      'maintenanceOnShutdown': ?maintenanceOnShutdown,
      'maintenanceReasons': ?maintenanceReasons,
      'maintenanceStatus': ?maintenanceStatus,
      'type': ?type,
      'windowEndTime': ?windowEndTime,
      'windowStartTime': ?windowStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canReschedule: pulumi.decodeOptionalInput(
        map['canReschedule'],
        pulumi.decodeBool,
      ),
      latestWindowStartTime: pulumi.decodeOptionalInput(
        map['latestWindowStartTime'],
        pulumi.decodeString,
      ),
      maintenanceOnShutdown: pulumi.decodeOptionalInput(
        map['maintenanceOnShutdown'],
        pulumi.decodeBool,
      ),
      maintenanceReasons: pulumi.decodeOptionalInput(
        map['maintenanceReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maintenanceStatus: pulumi.decodeOptionalInput(
        map['maintenanceStatus'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      windowEndTime: pulumi.decodeOptionalInput(
        map['windowEndTime'],
        pulumi.decodeString,
      ),
      windowStartTime: pulumi.decodeOptionalInput(
        map['windowStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
