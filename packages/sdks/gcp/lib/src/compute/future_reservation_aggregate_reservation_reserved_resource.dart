// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'future_reservation_aggregate_reservation_reserved_resource_accelerator.dart';

class const FutureReservationAggregateReservationReservedResource({
  /// Properties of accelerator resources in this reservation.
  /// Structure is documented below.
  final pulumi.Input<
    FutureReservationAggregateReservationReservedResourceAccelerator?
  >?
  accelerator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerator':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationAggregateReservationReservedResourceAccelerator,
            Map<String, dynamic>
          >(accelerator, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerator: pulumi.decodeOptionalObjectInput(
        map['accelerator'],
        FutureReservationAggregateReservationReservedResourceAccelerator
            .fromMap,
      ),
    );
  }
}
