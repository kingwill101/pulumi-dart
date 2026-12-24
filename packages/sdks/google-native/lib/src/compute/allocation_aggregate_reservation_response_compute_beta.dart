// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_aggregate_reservation_reserved_resource_info_response_compute_beta.dart';

/// This reservation type is specified by total resource amounts (e.g. total count of CPUs) and can account for multiple instance SKUs. In other words, one can create instances of varying shapes against this reservation.
class const AllocationAggregateReservationResponseComputeBeta({
  /// [Output only] List of resources currently in use.
  required final pulumi.Input<
    List<AllocationAggregateReservationReservedResourceInfoResponseComputeBeta>
  >
  inUseResources,

  /// List of reserved resources (CPUs, memory, accelerators).
  required final pulumi.Input<
    List<AllocationAggregateReservationReservedResourceInfoResponseComputeBeta>
  >
  reservedResources,

  /// The VM family that all instances scheduled against this reservation must belong to.
  required final pulumi.Input<String> vmFamily,

  /// The workload type of the instances that will target this reservation.
  required final pulumi.Input<String> workloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inUseResources':
          pulumi.Input.mapInputValue<
            List<
              AllocationAggregateReservationReservedResourceInfoResponseComputeBeta
            >,
            List<Map<String, dynamic>>
          >(
            inUseResources,
            (value) =>
                pulumi.Input.encodeList<
                  AllocationAggregateReservationReservedResourceInfoResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reservedResources':
          pulumi.Input.mapInputValue<
            List<
              AllocationAggregateReservationReservedResourceInfoResponseComputeBeta
            >,
            List<Map<String, dynamic>>
          >(
            reservedResources,
            (value) =>
                pulumi.Input.encodeList<
                  AllocationAggregateReservationReservedResourceInfoResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmFamily': vmFamily,
      'workloadType': workloadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inUseResources: pulumi.decodeInput(
        map['inUseResources'],
        (value) => pulumi.decodeObjectList(
          value,
          AllocationAggregateReservationReservedResourceInfoResponseComputeBeta
              .fromMap,
        ),
      ),
      reservedResources: pulumi.decodeInput(
        map['reservedResources'],
        (value) => pulumi.decodeObjectList(
          value,
          AllocationAggregateReservationReservedResourceInfoResponseComputeBeta
              .fromMap,
        ),
      ),
      vmFamily: pulumi.decodeInput(map['vmFamily'], pulumi.decodeString),
      workloadType: pulumi.decodeInput(
        map['workloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
