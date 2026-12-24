// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_aggregate_reservation_reserved_resource_info_accelerator_response_compute_beta.dart';

class const AllocationAggregateReservationReservedResourceInfoResponseComputeBeta({
  /// Properties of accelerator resources in this reservation.
  required final pulumi.Input<
    AllocationAggregateReservationReservedResourceInfoAcceleratorResponseComputeBeta
  >
  accelerator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerator':
          pulumi.Input.mapInputValue<
            AllocationAggregateReservationReservedResourceInfoAcceleratorResponseComputeBeta,
            Map<String, dynamic>
          >(accelerator, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerator: pulumi.decodeObjectInput(
        map['accelerator'],
        AllocationAggregateReservationReservedResourceInfoAcceleratorResponseComputeBeta
            .fromMap,
      ),
    );
  }
}
