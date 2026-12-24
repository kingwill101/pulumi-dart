// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_allocation.dart';

class const FargateServiceCapacity({
  /// Allocate tasks to Fargate On-Demand. If neither allocation is specified, use the Fargate launch
  /// type without requiring a cluster capacity-provider association.
  ///
  /// Default - Fargate On-Demand when spot is also omitted, otherwise not selected.
  final pulumi.Input<CapacityAllocation?>? onDemand,

  /// Allocate interruption-tolerant tasks to Fargate Spot. Unavailable Spot capacity is not
  /// automatically replaced by On-Demand capacity.
  ///
  /// Default - Not selected.
  final pulumi.Input<CapacityAllocation?>? spot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onDemand':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityAllocation,
            Map<String, dynamic>
          >(onDemand, (value) => value.toMap()),
      'spot':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityAllocation,
            Map<String, dynamic>
          >(spot, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onDemand: pulumi.decodeOptionalObjectInput(
        map['onDemand'],
        CapacityAllocation.fromMap,
      ),
      spot: pulumi.decodeOptionalObjectInput(
        map['spot'],
        CapacityAllocation.fromMap,
      ),
    );
  }
}
