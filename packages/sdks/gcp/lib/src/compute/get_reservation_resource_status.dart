// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_reservation_resource_status_health_info.dart';
import 'get_reservation_resource_status_reservation_maintenance.dart';
import 'get_reservation_resource_status_specific_sku_allocation.dart';

class const GetReservationResourceStatus({
  /// Health information for the reservation.
  required final pulumi.Input<List<GetReservationResourceStatusHealthInfo>>
  healthInfos,

  /// The number of reservation blocks associated with this reservation.
  required final pulumi.Input<int> reservationBlockCount,

  /// Maintenance information for this reservation
  required final pulumi.Input<
    List<GetReservationResourceStatusReservationMaintenance>
  >
  reservationMaintenances,

  /// Allocation Properties of this reservation.
  required final pulumi.Input<
    List<GetReservationResourceStatusSpecificSkuAllocation>
  >
  specificSkuAllocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthInfos':
          pulumi.Input.mapInputValue<
            List<GetReservationResourceStatusHealthInfo>,
            List<Map<String, dynamic>>
          >(
            healthInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetReservationResourceStatusHealthInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reservationBlockCount': reservationBlockCount,
      'reservationMaintenances':
          pulumi.Input.mapInputValue<
            List<GetReservationResourceStatusReservationMaintenance>,
            List<Map<String, dynamic>>
          >(
            reservationMaintenances,
            (value) =>
                pulumi.Input.encodeList<
                  GetReservationResourceStatusReservationMaintenance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'specificSkuAllocations':
          pulumi.Input.mapInputValue<
            List<GetReservationResourceStatusSpecificSkuAllocation>,
            List<Map<String, dynamic>>
          >(
            specificSkuAllocations,
            (value) =>
                pulumi.Input.encodeList<
                  GetReservationResourceStatusSpecificSkuAllocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthInfos: pulumi.decodeInput(
        map['healthInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationResourceStatusHealthInfo.fromMap,
        ),
      ),
      reservationBlockCount: pulumi.decodeInput(
        map['reservationBlockCount'],
        pulumi.decodeInt,
      ),
      reservationMaintenances: pulumi.decodeInput(
        map['reservationMaintenances'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationResourceStatusReservationMaintenance.fromMap,
        ),
      ),
      specificSkuAllocations: pulumi.decodeInput(
        map['specificSkuAllocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationResourceStatusSpecificSkuAllocation.fromMap,
        ),
      ),
    );
  }
}
