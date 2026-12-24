// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_spot_options_maintenance_strategies.dart';

class const FleetSpotOptions({
  /// How to allocate the target capacity across the Spot pools. Valid values: `diversified`, `lowestPrice`, `capacity-optimized`, `capacity-optimized-prioritized` and `price-capacity-optimized`. Default: `lowestPrice`.
  final pulumi.Input<String?>? allocationStrategy,

  /// Behavior when a Spot Instance is interrupted. Valid values: `hibernate`, `stop`, `terminate`. Default: `terminate`.
  final pulumi.Input<String?>? instanceInterruptionBehavior,

  /// Number of Spot pools across which to allocate your target Spot capacity. Valid only when Spot `allocationStrategy` is set to `lowestPrice`. Default: `1`.
  final pulumi.Input<int?>? instancePoolsToUseCount,

  /// Nested argument containing maintenance strategies for managing your Spot Instances that are at an elevated risk of being interrupted. Defined below.
  final pulumi.Input<FleetSpotOptionsMaintenanceStrategies?>?
  maintenanceStrategies,

  /// The maximum amount per hour for Spot Instances that you're willing to pay.
  final pulumi.Input<String?>? maxTotalPrice,

  /// The minimum target capacity for Spot Instances in the fleet. If the minimum target capacity is not reached, the fleet launches no instances. Supported only for fleets of type `instant`.
  final pulumi.Input<int?>? minTargetCapacity,

  /// Indicates that the fleet launches all Spot Instances into a single Availability Zone. Supported only for fleets of type `instant`.
  final pulumi.Input<bool?>? singleAvailabilityZone,

  /// Indicates that the fleet uses a single instance type to launch all Spot Instances in the fleet. Supported only for fleets of type `instant`.
  final pulumi.Input<bool?>? singleInstanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationStrategy': ?allocationStrategy,
      'instanceInterruptionBehavior': ?instanceInterruptionBehavior,
      'instancePoolsToUseCount': ?instancePoolsToUseCount,
      'maintenanceStrategies':
          ?pulumi.Input.mapOptionalInputValue<
            FleetSpotOptionsMaintenanceStrategies,
            Map<String, dynamic>
          >(maintenanceStrategies, (value) => value.toMap()),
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
      instanceInterruptionBehavior: pulumi.decodeOptionalInput(
        map['instanceInterruptionBehavior'],
        pulumi.decodeString,
      ),
      instancePoolsToUseCount: pulumi.decodeOptionalInput(
        map['instancePoolsToUseCount'],
        pulumi.decodeInt,
      ),
      maintenanceStrategies: pulumi.decodeOptionalObjectInput(
        map['maintenanceStrategies'],
        FleetSpotOptionsMaintenanceStrategies.fromMap,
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
