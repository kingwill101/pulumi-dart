// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_cluster_autoscaling_auto_provisioning_default_upgrade_setting_blue_green_setting_standard_rollout_policy.dart';

class const GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSettingBlueGreenSetting({
  /// Time needed after draining entire blue pool. After this period, blue pool will be cleaned up.
  ///
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  required final pulumi.Input<String> nodePoolSoakDuration,

  /// Standard policy for the blue-green upgrade.
  required final pulumi.Input<
    List<
      GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSettingBlueGreenSettingStandardRolloutPolicy
    >
  >
  standardRolloutPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodePoolSoakDuration': nodePoolSoakDuration,
      'standardRolloutPolicies':
          pulumi.Input.mapInputValue<
            List<
              GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSettingBlueGreenSettingStandardRolloutPolicy
            >,
            List<Map<String, dynamic>>
          >(
            standardRolloutPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSettingBlueGreenSettingStandardRolloutPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodePoolSoakDuration: pulumi.decodeInput(
        map['nodePoolSoakDuration'],
        pulumi.decodeString,
      ),
      standardRolloutPolicies: pulumi.decodeInput(
        map['standardRolloutPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSettingBlueGreenSettingStandardRolloutPolicy
              .fromMap,
        ),
      ),
    );
  }
}
