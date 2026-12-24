// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscaling_policy_basic_algorithm_yarn_config.dart';

class const AutoscalingPolicyBasicAlgorithm({
  /// Duration between scaling events. A scaling period starts after the
  /// update operation from the previous event has completed.
  /// Bounds: [2m, 1d]. Default: 2m.
  final pulumi.Input<String?>? cooldownPeriod,

  /// YARN autoscaling configuration.
  /// Structure is documented below.
  required final pulumi.Input<AutoscalingPolicyBasicAlgorithmYarnConfig>
  yarnConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cooldownPeriod': ?cooldownPeriod,
      'yarnConfig':
          pulumi.Input.mapInputValue<
            AutoscalingPolicyBasicAlgorithmYarnConfig,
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
      yarnConfig: pulumi.decodeObjectInput(
        map['yarnConfig'],
        AutoscalingPolicyBasicAlgorithmYarnConfig.fromMap,
      ),
    );
  }
}
