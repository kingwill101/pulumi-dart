// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_scaling_configuration_target_tracking_scaling_config.dart';

class const FleetScalingConfiguration({
  final pulumi.Input<int?>? desiredCapacity,

  /// Maximum number of instances in the ﬂeet when auto-scaling.
  final pulumi.Input<int?>? maxCapacity,

  /// Scaling type for a compute fleet. Valid value: `TARGET_TRACKING_SCALING`.
  final pulumi.Input<String?>? scalingType,

  /// Configuration block. Detailed below.
  final pulumi.Input<
    List<FleetScalingConfigurationTargetTrackingScalingConfig>?
  >?
  targetTrackingScalingConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredCapacity': ?desiredCapacity,
      'maxCapacity': ?maxCapacity,
      'scalingType': ?scalingType,
      'targetTrackingScalingConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FleetScalingConfigurationTargetTrackingScalingConfig>,
            List<Map<String, dynamic>>
          >(
            targetTrackingScalingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  FleetScalingConfigurationTargetTrackingScalingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredCapacity: pulumi.decodeOptionalInput(
        map['desiredCapacity'],
        pulumi.decodeInt,
      ),
      maxCapacity: pulumi.decodeOptionalInput(
        map['maxCapacity'],
        pulumi.decodeInt,
      ),
      scalingType: pulumi.decodeOptionalInput(
        map['scalingType'],
        pulumi.decodeString,
      ),
      targetTrackingScalingConfigs: pulumi.decodeOptionalInput(
        map['targetTrackingScalingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          FleetScalingConfigurationTargetTrackingScalingConfig.fromMap,
        ),
      ),
    );
  }
}
