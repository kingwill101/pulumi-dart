// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReservationSubBlockReservationSubBlockMaintenance({
  /// Number of instances that have ongoing maintenance.
  required final pulumi.Input<int> instanceMaintenanceOngoingCount,

  /// Number of instances that have pending maintenance.
  required final pulumi.Input<int> instanceMaintenancePendingCount,

  /// Number of hosts in the sub-block that have ongoing maintenance.
  required final pulumi.Input<int> maintenanceOngoingCount,

  /// Number of hosts in the sub-block that have pending maintenance.
  required final pulumi.Input<int> maintenancePendingCount,

  /// The type of maintenance for the reservation.
  required final pulumi.Input<String> schedulingType,

  /// Number of sub-block infrastructure that has ongoing maintenance.
  required final pulumi.Input<int> subblockInfraMaintenanceOngoingCount,

  /// Number of sub-block infrastructure that has pending maintenance.
  required final pulumi.Input<int> subblockInfraMaintenancePendingCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceMaintenanceOngoingCount': instanceMaintenanceOngoingCount,
      'instanceMaintenancePendingCount': instanceMaintenancePendingCount,
      'maintenanceOngoingCount': maintenanceOngoingCount,
      'maintenancePendingCount': maintenancePendingCount,
      'schedulingType': schedulingType,
      'subblockInfraMaintenanceOngoingCount':
          subblockInfraMaintenanceOngoingCount,
      'subblockInfraMaintenancePendingCount':
          subblockInfraMaintenancePendingCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceMaintenanceOngoingCount: pulumi.decodeInput(
        map['instanceMaintenanceOngoingCount'],
        pulumi.decodeInt,
      ),
      instanceMaintenancePendingCount: pulumi.decodeInput(
        map['instanceMaintenancePendingCount'],
        pulumi.decodeInt,
      ),
      maintenanceOngoingCount: pulumi.decodeInput(
        map['maintenanceOngoingCount'],
        pulumi.decodeInt,
      ),
      maintenancePendingCount: pulumi.decodeInput(
        map['maintenancePendingCount'],
        pulumi.decodeInt,
      ),
      schedulingType: pulumi.decodeInput(
        map['schedulingType'],
        pulumi.decodeString,
      ),
      subblockInfraMaintenanceOngoingCount: pulumi.decodeInput(
        map['subblockInfraMaintenanceOngoingCount'],
        pulumi.decodeInt,
      ),
      subblockInfraMaintenancePendingCount: pulumi.decodeInput(
        map['subblockInfraMaintenancePendingCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
