// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGroupMixedInstancesPolicyInstancesDistribution({
  /// Strategy used when launching on-demand instances.
  required final pulumi.Input<String> onDemandAllocationStrategy,

  /// Absolute minimum amount of desired capacity that must be fulfilled by on-demand instances.
  required final pulumi.Input<int> onDemandBaseCapacity,

  /// Percentages of On-Demand Instances and Spot Instances for your additional capacity beyond `onDemandBaseCapacity`.
  required final pulumi.Input<int> onDemandPercentageAboveBaseCapacity,

  /// Strategy used when launching Spot instances.
  required final pulumi.Input<String> spotAllocationStrategy,

  /// Number of Spot pools per availability zone to allocate capacity.
  required final pulumi.Input<int> spotInstancePools,

  /// Maximum price per unit hour that the user is willing to pay for the Spot instances.
  required final pulumi.Input<String> spotMaxPrice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onDemandAllocationStrategy': onDemandAllocationStrategy,
      'onDemandBaseCapacity': onDemandBaseCapacity,
      'onDemandPercentageAboveBaseCapacity':
          onDemandPercentageAboveBaseCapacity,
      'spotAllocationStrategy': spotAllocationStrategy,
      'spotInstancePools': spotInstancePools,
      'spotMaxPrice': spotMaxPrice,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onDemandAllocationStrategy: pulumi.decodeInput(
        map['onDemandAllocationStrategy'],
        pulumi.decodeString,
      ),
      onDemandBaseCapacity: pulumi.decodeInput(
        map['onDemandBaseCapacity'],
        pulumi.decodeInt,
      ),
      onDemandPercentageAboveBaseCapacity: pulumi.decodeInput(
        map['onDemandPercentageAboveBaseCapacity'],
        pulumi.decodeInt,
      ),
      spotAllocationStrategy: pulumi.decodeInput(
        map['spotAllocationStrategy'],
        pulumi.decodeString,
      ),
      spotInstancePools: pulumi.decodeInput(
        map['spotInstancePools'],
        pulumi.decodeInt,
      ),
      spotMaxPrice: pulumi.decodeInput(
        map['spotMaxPrice'],
        pulumi.decodeString,
      ),
    );
  }
}
