// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_aggregate_reservation_reserved_resource_info_accelerator.dart';

class const AllocationAggregateReservationReservedResourceInfo({
  /// Properties of accelerator resources in this reservation.
  final pulumi.Input<
    AllocationAggregateReservationReservedResourceInfoAccelerator?
  >?
  accelerator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerator':
          ?pulumi.Input.mapOptionalInputValue<
            AllocationAggregateReservationReservedResourceInfoAccelerator,
            Map<String, dynamic>
          >(accelerator, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerator: pulumi.decodeOptionalObjectInput(
        map['accelerator'],
        AllocationAggregateReservationReservedResourceInfoAccelerator.fromMap,
      ),
    );
  }
}
