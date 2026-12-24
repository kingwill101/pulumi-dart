// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetTargetCapacitySpecification({
  /// Default target capacity type. Valid values: `on-demand`, `spot`.
  required final pulumi.Input<String> defaultTargetCapacityType,

  /// The number of On-Demand units to request.
  final pulumi.Input<int?>? onDemandTargetCapacity,

  /// The number of Spot units to request.
  final pulumi.Input<int?>? spotTargetCapacity,

  /// The unit for the target capacity.
  /// If you specify `targetCapacityUnitType`, `instanceRequirements` must be specified.
  final pulumi.Input<String?>? targetCapacityUnitType,

  /// The number of units to request, filled using `defaultTargetCapacityType`.
  required final pulumi.Input<int> totalTargetCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultTargetCapacityType': defaultTargetCapacityType,
      'onDemandTargetCapacity': ?onDemandTargetCapacity,
      'spotTargetCapacity': ?spotTargetCapacity,
      'targetCapacityUnitType': ?targetCapacityUnitType,
      'totalTargetCapacity': totalTargetCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultTargetCapacityType: pulumi.decodeInput(
        map['defaultTargetCapacityType'],
        pulumi.decodeString,
      ),
      onDemandTargetCapacity: pulumi.decodeOptionalInput(
        map['onDemandTargetCapacity'],
        pulumi.decodeInt,
      ),
      spotTargetCapacity: pulumi.decodeOptionalInput(
        map['spotTargetCapacity'],
        pulumi.decodeInt,
      ),
      targetCapacityUnitType: pulumi.decodeOptionalInput(
        map['targetCapacityUnitType'],
        pulumi.decodeString,
      ),
      totalTargetCapacity: pulumi.decodeInput(
        map['totalTargetCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
