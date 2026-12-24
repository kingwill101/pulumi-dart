// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_fleet_scaling_configuration_target_tracking_scaling_config.dart';

class const GetFleetScalingConfiguration({
  /// The desired number of instances in the ﬂeet when auto-scaling.
  required final pulumi.Input<int> desiredCapacity,

  /// The maximum number of instances in the ﬂeet when auto-scaling.
  required final pulumi.Input<int> maxCapacity,

  /// The scaling type for a compute fleet.
  required final pulumi.Input<String> scalingType,

  /// Nested attribute containing information about thresholds when new instance is auto-scaled into the compute fleet.
  required final pulumi.Input<
    List<GetFleetScalingConfigurationTargetTrackingScalingConfig>
  >
  targetTrackingScalingConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredCapacity': desiredCapacity,
      'maxCapacity': maxCapacity,
      'scalingType': scalingType,
      'targetTrackingScalingConfigs':
          pulumi.Input.mapInputValue<
            List<GetFleetScalingConfigurationTargetTrackingScalingConfig>,
            List<Map<String, dynamic>>
          >(
            targetTrackingScalingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetFleetScalingConfigurationTargetTrackingScalingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredCapacity: pulumi.decodeInput(
        map['desiredCapacity'],
        pulumi.decodeInt,
      ),
      maxCapacity: pulumi.decodeInput(map['maxCapacity'], pulumi.decodeInt),
      scalingType: pulumi.decodeInput(map['scalingType'], pulumi.decodeString),
      targetTrackingScalingConfigs: pulumi.decodeInput(
        map['targetTrackingScalingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFleetScalingConfigurationTargetTrackingScalingConfig.fromMap,
        ),
      ),
    );
  }
}
