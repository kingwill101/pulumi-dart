// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_reservation_resource_status_reservation_maintenance_upcoming_group_maintenance.dart';

class const GetReservationResourceStatusReservationMaintenance({
  /// Describes number of instances that have ongoing maintenance.
  required final pulumi.Input<int> instanceMaintenanceOngoingCount,

  /// Describes number of instances that have pending maintenance.
  required final pulumi.Input<int> instanceMaintenancePendingCount,

  /// Progress for ongoing maintenance for this group of VMs/hosts. Describes number of hosts in the block that have ongoing maintenance.
  required final pulumi.Input<int> maintenanceOngoingCount,

  /// Progress for ongoing maintenance for this group of VMs/hosts. Describes number of hosts in the block that have pending maintenance.
  required final pulumi.Input<int> maintenancePendingCount,

  /// The type of maintenance for the reservation.
  required final pulumi.Input<String> schedulingType,

  /// Describes number of subblock Infrastructure that has ongoing maintenance. Here, Subblock Infrastructure Maintenance pertains to upstream hardware contained in the Subblock that is necessary for a VM Family(e.g. NVLink Domains). Not all VM Families will support this field.
  required final pulumi.Input<int> subblockInfraMaintenanceOngoingCount,

  /// Describes number of subblock Infrastructure that has pending maintenance. Here, Subblock Infrastructure Maintenance pertains to upstream hardware contained in the Subblock that is necessary for a VM Family (e.g. NVLink Domains). Not all VM Families will support this field.
  required final pulumi.Input<int> subblockInfraMaintenancePendingCount,

  /// Maintenance information on this group of VMs.
  required final pulumi.Input<
    List<
      GetReservationResourceStatusReservationMaintenanceUpcomingGroupMaintenance
    >
  >
  upcomingGroupMaintenances,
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
      'upcomingGroupMaintenances':
          pulumi.Input.mapInputValue<
            List<
              GetReservationResourceStatusReservationMaintenanceUpcomingGroupMaintenance
            >,
            List<Map<String, dynamic>>
          >(
            upcomingGroupMaintenances,
            (value) =>
                pulumi.Input.encodeList<
                  GetReservationResourceStatusReservationMaintenanceUpcomingGroupMaintenance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      upcomingGroupMaintenances: pulumi.decodeInput(
        map['upcomingGroupMaintenances'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationResourceStatusReservationMaintenanceUpcomingGroupMaintenance
              .fromMap,
        ),
      ),
    );
  }
}
