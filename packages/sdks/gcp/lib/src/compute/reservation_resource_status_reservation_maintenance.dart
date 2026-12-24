// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reservation_resource_status_reservation_maintenance_upcoming_group_maintenance.dart';

class const ReservationResourceStatusReservationMaintenance({
  /// (Output)
  /// Describes number of instances that have ongoing maintenance.
  final pulumi.Input<int?>? instanceMaintenanceOngoingCount,

  /// (Output)
  /// Describes number of instances that have pending maintenance.
  final pulumi.Input<int?>? instanceMaintenancePendingCount,

  /// (Output)
  /// Progress for ongoing maintenance for this group of VMs/hosts. Describes number of hosts in the block that have ongoing maintenance.
  final pulumi.Input<int?>? maintenanceOngoingCount,

  /// (Output)
  /// Progress for ongoing maintenance for this group of VMs/hosts. Describes number of hosts in the block that have pending maintenance.
  final pulumi.Input<int?>? maintenancePendingCount,

  /// (Output)
  /// The type of maintenance for the reservation.
  final pulumi.Input<String?>? schedulingType,

  /// (Output)
  /// Describes number of subblock Infrastructure that has ongoing maintenance. Here, Subblock Infrastructure Maintenance pertains to upstream hardware contained in the Subblock that is necessary for a VM Family(e.g. NVLink Domains). Not all VM Families will support this field.
  final pulumi.Input<int?>? subblockInfraMaintenanceOngoingCount,

  /// (Output)
  /// Describes number of subblock Infrastructure that has pending maintenance. Here, Subblock Infrastructure Maintenance pertains to upstream hardware contained in the Subblock that is necessary for a VM Family (e.g. NVLink Domains). Not all VM Families will support this field.
  final pulumi.Input<int?>? subblockInfraMaintenancePendingCount,

  /// (Output)
  /// Maintenance information on this group of VMs.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ReservationResourceStatusReservationMaintenanceUpcomingGroupMaintenance
    >?
  >?
  upcomingGroupMaintenances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceMaintenanceOngoingCount': ?instanceMaintenanceOngoingCount,
      'instanceMaintenancePendingCount': ?instanceMaintenancePendingCount,
      'maintenanceOngoingCount': ?maintenanceOngoingCount,
      'maintenancePendingCount': ?maintenancePendingCount,
      'schedulingType': ?schedulingType,
      'subblockInfraMaintenanceOngoingCount':
          ?subblockInfraMaintenanceOngoingCount,
      'subblockInfraMaintenancePendingCount':
          ?subblockInfraMaintenancePendingCount,
      'upcomingGroupMaintenances':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ReservationResourceStatusReservationMaintenanceUpcomingGroupMaintenance
            >,
            List<Map<String, dynamic>>
          >(
            upcomingGroupMaintenances,
            (value) =>
                pulumi.Input.encodeList<
                  ReservationResourceStatusReservationMaintenanceUpcomingGroupMaintenance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceMaintenanceOngoingCount: pulumi.decodeOptionalInput(
        map['instanceMaintenanceOngoingCount'],
        pulumi.decodeInt,
      ),
      instanceMaintenancePendingCount: pulumi.decodeOptionalInput(
        map['instanceMaintenancePendingCount'],
        pulumi.decodeInt,
      ),
      maintenanceOngoingCount: pulumi.decodeOptionalInput(
        map['maintenanceOngoingCount'],
        pulumi.decodeInt,
      ),
      maintenancePendingCount: pulumi.decodeOptionalInput(
        map['maintenancePendingCount'],
        pulumi.decodeInt,
      ),
      schedulingType: pulumi.decodeOptionalInput(
        map['schedulingType'],
        pulumi.decodeString,
      ),
      subblockInfraMaintenanceOngoingCount: pulumi.decodeOptionalInput(
        map['subblockInfraMaintenanceOngoingCount'],
        pulumi.decodeInt,
      ),
      subblockInfraMaintenancePendingCount: pulumi.decodeOptionalInput(
        map['subblockInfraMaintenancePendingCount'],
        pulumi.decodeInt,
      ),
      upcomingGroupMaintenances: pulumi.decodeOptionalInput(
        map['upcomingGroupMaintenances'],
        (value) => pulumi.decodeObjectList(
          value,
          ReservationResourceStatusReservationMaintenanceUpcomingGroupMaintenance
              .fromMap,
        ),
      ),
    );
  }
}
