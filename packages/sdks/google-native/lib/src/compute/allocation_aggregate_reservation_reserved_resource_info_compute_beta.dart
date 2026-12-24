// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_aggregate_reservation_reserved_resource_info_accelerator_compute_beta.dart';

class const AllocationAggregateReservationReservedResourceInfoComputeBeta({
  /// Properties of accelerator resources in this reservation.
  final pulumi.Input<
    AllocationAggregateReservationReservedResourceInfoAcceleratorComputeBeta?
  >?
  accelerator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerator':
          ?pulumi.Input.mapOptionalInputValue<
            AllocationAggregateReservationReservedResourceInfoAcceleratorComputeBeta,
            Map<String, dynamic>
          >(accelerator, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerator: pulumi.decodeOptionalObjectInput(
        map['accelerator'],
        AllocationAggregateReservationReservedResourceInfoAcceleratorComputeBeta
            .fromMap,
      ),
    );
  }
}
