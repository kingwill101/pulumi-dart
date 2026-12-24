// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_yarn_autoscaling_config_response.dart';
import 'spark_standalone_autoscaling_config_response.dart';

/// Basic algorithm for autoscaling.
class const BasicAutoscalingAlgorithmResponse({
  /// Optional. Duration between scaling events. A scaling period starts after the update operation from the previous event has completed.Bounds: 2m, 1d. Default: 2m.
  required final pulumi.Input<String> cooldownPeriod,

  /// Optional. Spark Standalone autoscaling configuration
  required final pulumi.Input<SparkStandaloneAutoscalingConfigResponse>
  sparkStandaloneConfig,

  /// Optional. YARN autoscaling configuration.
  required final pulumi.Input<BasicYarnAutoscalingConfigResponse> yarnConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cooldownPeriod': cooldownPeriod,
      'sparkStandaloneConfig':
          pulumi.Input.mapInputValue<
            SparkStandaloneAutoscalingConfigResponse,
            Map<String, dynamic>
          >(sparkStandaloneConfig, (value) => value.toMap()),
      'yarnConfig':
          pulumi.Input.mapInputValue<
            BasicYarnAutoscalingConfigResponse,
            Map<String, dynamic>
          >(yarnConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cooldownPeriod: pulumi.decodeInput(
        map['cooldownPeriod'],
        pulumi.decodeString,
      ),
      sparkStandaloneConfig: pulumi.decodeObjectInput(
        map['sparkStandaloneConfig'],
        SparkStandaloneAutoscalingConfigResponse.fromMap,
      ),
      yarnConfig: pulumi.decodeObjectInput(
        map['yarnConfig'],
        BasicYarnAutoscalingConfigResponse.fromMap,
      ),
    );
  }
}
