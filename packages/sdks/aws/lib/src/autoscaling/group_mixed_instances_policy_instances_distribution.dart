// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupMixedInstancesPolicyInstancesDistribution({
  /// Strategy to use when launching on-demand instances. Valid values: `prioritized`, `lowest-price`. Default: `prioritized`.
  final pulumi.Input<String?>? onDemandAllocationStrategy,

  /// Absolute minimum amount of desired capacity that must be fulfilled by on-demand instances. Default: `0`.
  final pulumi.Input<int?>? onDemandBaseCapacity,

  /// Percentage split between on-demand and Spot instances above the base on-demand capacity. Default: `100`.
  final pulumi.Input<int?>? onDemandPercentageAboveBaseCapacity,

  /// How to allocate capacity across the Spot pools. Valid values: `lowest-price`, `capacity-optimized`, `capacity-optimized-prioritized`, and `price-capacity-optimized`. Default: `lowest-price`.
  final pulumi.Input<String?>? spotAllocationStrategy,

  /// Number of Spot pools per availability zone to allocate capacity. EC2 Auto Scaling selects the cheapest Spot pools and evenly allocates Spot capacity across the number of Spot pools that you specify. Only available with `spotAllocationStrategy` set to `lowest-price`. Otherwise it must be set to `0`, if it has been defined before. Default: `2`.
  final pulumi.Input<int?>? spotInstancePools,

  /// Maximum price per unit hour that the user is willing to pay for the Spot instances. Default: an empty string which means the on-demand price.
  final pulumi.Input<String?>? spotMaxPrice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onDemandAllocationStrategy': ?onDemandAllocationStrategy,
      'onDemandBaseCapacity': ?onDemandBaseCapacity,
      'onDemandPercentageAboveBaseCapacity':
          ?onDemandPercentageAboveBaseCapacity,
      'spotAllocationStrategy': ?spotAllocationStrategy,
      'spotInstancePools': ?spotInstancePools,
      'spotMaxPrice': ?spotMaxPrice,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onDemandAllocationStrategy: pulumi.decodeOptionalInput(
        map['onDemandAllocationStrategy'],
        pulumi.decodeString,
      ),
      onDemandBaseCapacity: pulumi.decodeOptionalInput(
        map['onDemandBaseCapacity'],
        pulumi.decodeInt,
      ),
      onDemandPercentageAboveBaseCapacity: pulumi.decodeOptionalInput(
        map['onDemandPercentageAboveBaseCapacity'],
        pulumi.decodeInt,
      ),
      spotAllocationStrategy: pulumi.decodeOptionalInput(
        map['spotAllocationStrategy'],
        pulumi.decodeString,
      ),
      spotInstancePools: pulumi.decodeOptionalInput(
        map['spotInstancePools'],
        pulumi.decodeInt,
      ),
      spotMaxPrice: pulumi.decodeOptionalInput(
        map['spotMaxPrice'],
        pulumi.decodeString,
      ),
    );
  }
}
