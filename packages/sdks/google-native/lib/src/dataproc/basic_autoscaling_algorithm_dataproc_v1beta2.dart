// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_yarn_autoscaling_config_dataproc_v1beta2.dart';

/// Basic algorithm for autoscaling.
class const BasicAutoscalingAlgorithmDataprocV1beta2({
  /// Optional. Duration between scaling events. A scaling period starts after the update operation from the previous event has completed.Bounds: 2m, 1d. Default: 2m.
  final pulumi.Input<String?>? cooldownPeriod,

  /// Optional. YARN autoscaling configuration.
  final pulumi.Input<BasicYarnAutoscalingConfigDataprocV1beta2?>? yarnConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cooldownPeriod': ?cooldownPeriod,
      'yarnConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BasicYarnAutoscalingConfigDataprocV1beta2,
            Map<String, dynamic>
          >(yarnConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cooldownPeriod: pulumi.decodeOptionalInput(
        map['cooldownPeriod'],
        pulumi.decodeString,
      ),
      yarnConfig: pulumi.decodeOptionalObjectInput(
        map['yarnConfig'],
        BasicYarnAutoscalingConfigDataprocV1beta2.fromMap,
      ),
    );
  }
}
