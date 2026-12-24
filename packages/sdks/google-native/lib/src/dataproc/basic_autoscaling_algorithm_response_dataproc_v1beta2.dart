// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_yarn_autoscaling_config_response_dataproc_v1beta2.dart';

/// Basic algorithm for autoscaling.
class const BasicAutoscalingAlgorithmResponseDataprocV1beta2({
  /// Optional. Duration between scaling events. A scaling period starts after the update operation from the previous event has completed.Bounds: 2m, 1d. Default: 2m.
  required final pulumi.Input<String> cooldownPeriod,

  /// Optional. YARN autoscaling configuration.
  required final pulumi.Input<BasicYarnAutoscalingConfigResponseDataprocV1beta2>
  yarnConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cooldownPeriod': cooldownPeriod,
      'yarnConfig':
          pulumi.Input.mapInputValue<
            BasicYarnAutoscalingConfigResponseDataprocV1beta2,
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
      yarnConfig: pulumi.decodeObjectInput(
        map['yarnConfig'],
        BasicYarnAutoscalingConfigResponseDataprocV1beta2.fromMap,
      ),
    );
  }
}
