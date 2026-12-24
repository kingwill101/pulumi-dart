// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_capacity_reservation_specification_capacity_reservation_target.dart';

class const GroupCapacityReservationSpecification({
  /// Capacity Reservation preference helps you use Capacity Reservations efficiently by prioritizing reserved capacity in a Capacity Reservation before using On-Demand capacity. Valid values are `default`, `capacity-reservations-only`, `capacity-reservations-first` and `none`. Default is `default`.
  final pulumi.Input<String?>? capacityReservationPreference,

  /// Describes a target Capacity Reservation or Capacity Reservation resource group.
  final pulumi.Input<
    GroupCapacityReservationSpecificationCapacityReservationTarget?
  >?
  capacityReservationTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationPreference': ?capacityReservationPreference,
      'capacityReservationTarget':
          ?pulumi.Input.mapOptionalInputValue<
            GroupCapacityReservationSpecificationCapacityReservationTarget,
            Map<String, dynamic>
          >(capacityReservationTarget, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationPreference: pulumi.decodeOptionalInput(
        map['capacityReservationPreference'],
        pulumi.decodeString,
      ),
      capacityReservationTarget: pulumi.decodeOptionalObjectInput(
        map['capacityReservationTarget'],
        GroupCapacityReservationSpecificationCapacityReservationTarget.fromMap,
      ),
    );
  }
}
