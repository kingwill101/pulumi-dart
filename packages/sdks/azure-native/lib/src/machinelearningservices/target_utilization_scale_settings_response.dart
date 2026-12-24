// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class TargetUtilizationScaleSettingsResponse {
  /// The maximum number of instances that the deployment can scale to. The quota will be reserved for max_instances.
  final pulumi.Input<int?>? maxInstances;

  /// The minimum number of instances to always be present.
  final pulumi.Input<int?>? minInstances;

  /// The polling interval in ISO 8691 format. Only supports duration with precision as low as Seconds.
  final pulumi.Input<String?>? pollingInterval;

  /// Expected value is 'TargetUtilization'.
  final pulumi.Input<String> scaleType;

  /// Target CPU usage for the autoscaler.
  final pulumi.Input<int?>? targetUtilizationPercentage;

  /// Creates a new [TargetUtilizationScaleSettingsResponse].
  /// [maxInstances] The maximum number of instances that the deployment can scale to. The quota will be reserved for max_instances.
  /// [minInstances] The minimum number of instances to always be present.
  /// [pollingInterval] The polling interval in ISO 8691 format. Only supports duration with precision as low as Seconds.
  /// [scaleType] Expected value is 'TargetUtilization'.
  /// [targetUtilizationPercentage] Target CPU usage for the autoscaler.
  new({
    pulumi.Input<int?>? maxInstances,
    pulumi.Input<int?>? minInstances,
    pulumi.Input<String?>? pollingInterval,
    required this.scaleType,
    pulumi.Input<int?>? targetUtilizationPercentage,
  }) : maxInstances = maxInstances ?? pulumi.Input.fromValue(1),
       minInstances = minInstances ?? pulumi.Input.fromValue(1),
       pollingInterval = pollingInterval ?? pulumi.Input.fromValue('PT1S'),
       targetUtilizationPercentage =
           targetUtilizationPercentage ?? pulumi.Input.fromValue(70);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxInstances': ?maxInstances,
      'minInstances': ?minInstances,
      'pollingInterval': ?pollingInterval,
      'scaleType': scaleType,
      'targetUtilizationPercentage': ?targetUtilizationPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxInstances: pulumi.decodeOptionalInput(
        map['maxInstances'],
        pulumi.decodeInt,
      ),
      minInstances: pulumi.decodeOptionalInput(
        map['minInstances'],
        pulumi.decodeInt,
      ),
      pollingInterval: pulumi.decodeOptionalInput(
        map['pollingInterval'],
        pulumi.decodeString,
      ),
      scaleType: pulumi.decodeInput(map['scaleType'], pulumi.decodeString),
      targetUtilizationPercentage: pulumi.decodeOptionalInput(
        map['targetUtilizationPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
