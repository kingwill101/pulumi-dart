// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_upgrade_settings_blue_green_settings_autoscaled_rollout_policy.dart';
import 'node_pool_upgrade_settings_blue_green_settings_standard_rollout_policy.dart';

class const NodePoolUpgradeSettingsBlueGreenSettings({
  /// ) Autoscaled rollout policy for blue-green upgrade. Structure is documented below.
  final pulumi.Input<
    NodePoolUpgradeSettingsBlueGreenSettingsAutoscaledRolloutPolicy?
  >?
  autoscaledRolloutPolicy,

  /// Time needed after draining the entire blue pool.
  /// After this period, the blue pool will be cleaned up.
  final pulumi.Input<String?>? nodePoolSoakDuration,

  /// Specifies the standard policy settings for blue-green upgrades. Structure is documented below.
  final pulumi.Input<
    NodePoolUpgradeSettingsBlueGreenSettingsStandardRolloutPolicy?
  >?
  standardRolloutPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaledRolloutPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolUpgradeSettingsBlueGreenSettingsAutoscaledRolloutPolicy,
            Map<String, dynamic>
          >(autoscaledRolloutPolicy, (value) => value.toMap()),
      'nodePoolSoakDuration': ?nodePoolSoakDuration,
      'standardRolloutPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolUpgradeSettingsBlueGreenSettingsStandardRolloutPolicy,
            Map<String, dynamic>
          >(standardRolloutPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaledRolloutPolicy: pulumi.decodeOptionalObjectInput(
        map['autoscaledRolloutPolicy'],
        NodePoolUpgradeSettingsBlueGreenSettingsAutoscaledRolloutPolicy.fromMap,
      ),
      nodePoolSoakDuration: pulumi.decodeOptionalInput(
        map['nodePoolSoakDuration'],
        pulumi.decodeString,
      ),
      standardRolloutPolicy: pulumi.decodeOptionalObjectInput(
        map['standardRolloutPolicy'],
        NodePoolUpgradeSettingsBlueGreenSettingsStandardRolloutPolicy.fromMap,
      ),
    );
  }
}
