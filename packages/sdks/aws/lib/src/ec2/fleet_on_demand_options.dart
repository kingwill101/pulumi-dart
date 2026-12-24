// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_on_demand_options_capacity_reservation_options.dart';

class const FleetOnDemandOptions({
  /// The order of the launch template overrides to use in fulfilling On-Demand capacity. Valid values: `lowestPrice`, `prioritized`. Default: `lowestPrice`.
  final pulumi.Input<String?>? allocationStrategy,

  /// The strategy for using unused Capacity Reservations for fulfilling On-Demand capacity. Supported only for fleets of type `instant`.
  final pulumi.Input<FleetOnDemandOptionsCapacityReservationOptions?>?
  capacityReservationOptions,

  /// The maximum amount per hour for On-Demand Instances that you're willing to pay.
  final pulumi.Input<String?>? maxTotalPrice,

  /// The minimum target capacity for On-Demand Instances in the fleet. If the minimum target capacity is not reached, the fleet launches no instances. Supported only for fleets of type `instant`.
  /// If you specify `minTargetCapacity`, at least one of the following must be specified: `singleAvailabilityZone` or `singleInstanceType`.
  final pulumi.Input<int?>? minTargetCapacity,

  /// Indicates that the fleet launches all On-Demand Instances into a single Availability Zone. Supported only for fleets of type `instant`.
  final pulumi.Input<bool?>? singleAvailabilityZone,

  /// Indicates that the fleet uses a single instance type to launch all On-Demand Instances in the fleet. Supported only for fleets of type `instant`.
  final pulumi.Input<bool?>? singleInstanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationStrategy': ?allocationStrategy,
      'capacityReservationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FleetOnDemandOptionsCapacityReservationOptions,
            Map<String, dynamic>
          >(capacityReservationOptions, (value) => value.toMap()),
      'maxTotalPrice': ?maxTotalPrice,
      'minTargetCapacity': ?minTargetCapacity,
      'singleAvailabilityZone': ?singleAvailabilityZone,
      'singleInstanceType': ?singleInstanceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationStrategy: pulumi.decodeOptionalInput(
        map['allocationStrategy'],
        pulumi.decodeString,
      ),
      capacityReservationOptions: pulumi.decodeOptionalObjectInput(
        map['capacityReservationOptions'],
        FleetOnDemandOptionsCapacityReservationOptions.fromMap,
      ),
      maxTotalPrice: pulumi.decodeOptionalInput(
        map['maxTotalPrice'],
        pulumi.decodeString,
      ),
      minTargetCapacity: pulumi.decodeOptionalInput(
        map['minTargetCapacity'],
        pulumi.decodeInt,
      ),
      singleAvailabilityZone: pulumi.decodeOptionalInput(
        map['singleAvailabilityZone'],
        pulumi.decodeBool,
      ),
      singleInstanceType: pulumi.decodeOptionalInput(
        map['singleInstanceType'],
        pulumi.decodeBool,
      ),
    );
  }
}
