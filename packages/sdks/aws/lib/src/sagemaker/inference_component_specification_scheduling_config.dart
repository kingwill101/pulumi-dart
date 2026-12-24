// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_component_specification_scheduling_config_availability_zone_balance.dart';

class const InferenceComponentSpecificationSchedulingConfig({
  /// Configuration for balancing copies across Availability Zones. See `availabilityZoneBalance` Block.
  final pulumi.Input<
    InferenceComponentSpecificationSchedulingConfigAvailabilityZoneBalance?
  >?
  availabilityZoneBalance,

  /// Strategy for placing inference component copies. Valid values: `SPREAD`, `BINPACK`.
  required final pulumi.Input<String> placementStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZoneBalance':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceComponentSpecificationSchedulingConfigAvailabilityZoneBalance,
            Map<String, dynamic>
          >(availabilityZoneBalance, (value) => value.toMap()),
      'placementStrategy': placementStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneBalance: pulumi.decodeOptionalObjectInput(
        map['availabilityZoneBalance'],
        InferenceComponentSpecificationSchedulingConfigAvailabilityZoneBalance
            .fromMap,
      ),
      placementStrategy: pulumi.decodeInput(
        map['placementStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
