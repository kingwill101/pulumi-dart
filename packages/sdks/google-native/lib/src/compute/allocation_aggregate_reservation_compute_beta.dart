// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_aggregate_reservation_reserved_resource_info_compute_beta.dart';
import 'allocation_aggregate_reservation_vm_family_compute_beta.dart';
import 'allocation_aggregate_reservation_workload_type_compute_beta.dart';

/// This reservation type is specified by total resource amounts (e.g. total count of CPUs) and can account for multiple instance SKUs. In other words, one can create instances of varying shapes against this reservation.
class const AllocationAggregateReservationComputeBeta({
  /// List of reserved resources (CPUs, memory, accelerators).
  final pulumi.Input<
    List<AllocationAggregateReservationReservedResourceInfoComputeBeta>?
  >?
  reservedResources,

  /// The VM family that all instances scheduled against this reservation must belong to.
  final pulumi.Input<AllocationAggregateReservationVmFamilyComputeBeta?>?
  vmFamily,

  /// The workload type of the instances that will target this reservation.
  final pulumi.Input<AllocationAggregateReservationWorkloadTypeComputeBeta?>?
  workloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reservedResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AllocationAggregateReservationReservedResourceInfoComputeBeta>,
            List<Map<String, dynamic>>
          >(
            reservedResources,
            (value) =>
                pulumi.Input.encodeList<
                  AllocationAggregateReservationReservedResourceInfoComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmFamily':
          ?pulumi.Input.mapOptionalInputValue<
            AllocationAggregateReservationVmFamilyComputeBeta,
            String
          >(vmFamily, (value) => value.wireValue),
      'workloadType':
          ?pulumi.Input.mapOptionalInputValue<
            AllocationAggregateReservationWorkloadTypeComputeBeta,
            String
          >(workloadType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reservedResources: pulumi.decodeOptionalInput(
        map['reservedResources'],
        (value) => pulumi.decodeObjectList(
          value,
          AllocationAggregateReservationReservedResourceInfoComputeBeta.fromMap,
        ),
      ),
      vmFamily: pulumi.decodeEnumOptionalInput(
        map['vmFamily'],
        AllocationAggregateReservationVmFamilyComputeBeta.fromValue,
      ),
      workloadType: pulumi.decodeEnumOptionalInput(
        map['workloadType'],
        AllocationAggregateReservationWorkloadTypeComputeBeta.fromValue,
      ),
    );
  }
}
