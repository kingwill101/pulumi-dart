// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reservation_resource_status_health_info.dart';
import 'reservation_resource_status_reservation_maintenance.dart';
import 'reservation_resource_status_specific_sku_allocation.dart';

class const ReservationResourceStatus({
  /// (Output)
  /// Health information for the reservation.
  /// Structure is documented below.
  final pulumi.Input<List<ReservationResourceStatusHealthInfo>?>? healthInfos,

  /// (Output)
  /// The number of reservation blocks associated with this reservation.
  final pulumi.Input<int?>? reservationBlockCount,

  /// (Output)
  /// Maintenance information for this reservation
  /// Structure is documented below.
  final pulumi.Input<List<ReservationResourceStatusReservationMaintenance>?>?
  reservationMaintenances,

  /// (Output)
  /// Allocation Properties of this reservation.
  /// Structure is documented below.
  final pulumi.Input<List<ReservationResourceStatusSpecificSkuAllocation>?>?
  specificSkuAllocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReservationResourceStatusHealthInfo>,
            List<Map<String, dynamic>>
          >(
            healthInfos,
            (value) =>
                pulumi.Input.encodeList<
                  ReservationResourceStatusHealthInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reservationBlockCount': ?reservationBlockCount,
      'reservationMaintenances':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReservationResourceStatusReservationMaintenance>,
            List<Map<String, dynamic>>
          >(
            reservationMaintenances,
            (value) =>
                pulumi.Input.encodeList<
                  ReservationResourceStatusReservationMaintenance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'specificSkuAllocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReservationResourceStatusSpecificSkuAllocation>,
            List<Map<String, dynamic>>
          >(
            specificSkuAllocations,
            (value) =>
                pulumi.Input.encodeList<
                  ReservationResourceStatusSpecificSkuAllocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthInfos: pulumi.decodeOptionalInput(
        map['healthInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          ReservationResourceStatusHealthInfo.fromMap,
        ),
      ),
      reservationBlockCount: pulumi.decodeOptionalInput(
        map['reservationBlockCount'],
        pulumi.decodeInt,
      ),
      reservationMaintenances: pulumi.decodeOptionalInput(
        map['reservationMaintenances'],
        (value) => pulumi.decodeObjectList(
          value,
          ReservationResourceStatusReservationMaintenance.fromMap,
        ),
      ),
      specificSkuAllocations: pulumi.decodeOptionalInput(
        map['specificSkuAllocations'],
        (value) => pulumi.decodeObjectList(
          value,
          ReservationResourceStatusSpecificSkuAllocation.fromMap,
        ),
      ),
    );
  }
}
