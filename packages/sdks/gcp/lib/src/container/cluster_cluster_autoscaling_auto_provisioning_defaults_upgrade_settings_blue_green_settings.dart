// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_autoscaling_auto_provisioning_defaults_upgrade_settings_blue_green_settings_standard_rollout_policy.dart';

class const ClusterClusterAutoscalingAutoProvisioningDefaultsUpgradeSettingsBlueGreenSettings({
  /// Time needed after draining entire blue pool. After this period, blue pool will be cleaned up. A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? nodePoolSoakDuration,

  /// Standard policy for the blue-green upgrade. To be specified when strategy is set to BLUE_GREEN. Structure is documented below.
  final pulumi.Input<
    ClusterClusterAutoscalingAutoProvisioningDefaultsUpgradeSettingsBlueGreenSettingsStandardRolloutPolicy?
  >?
  standardRolloutPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodePoolSoakDuration': ?nodePoolSoakDuration,
      'standardRolloutPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterAutoscalingAutoProvisioningDefaultsUpgradeSettingsBlueGreenSettingsStandardRolloutPolicy,
            Map<String, dynamic>
          >(standardRolloutPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodePoolSoakDuration: pulumi.decodeOptionalInput(
        map['nodePoolSoakDuration'],
        pulumi.decodeString,
      ),
      standardRolloutPolicy: pulumi.decodeOptionalObjectInput(
        map['standardRolloutPolicy'],
        ClusterClusterAutoscalingAutoProvisioningDefaultsUpgradeSettingsBlueGreenSettingsStandardRolloutPolicy
            .fromMap,
      ),
    );
  }
}
