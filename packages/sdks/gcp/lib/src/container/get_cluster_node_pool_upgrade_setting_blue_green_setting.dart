// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_upgrade_setting_blue_green_setting_autoscaled_rollout_policy.dart';
import 'get_cluster_node_pool_upgrade_setting_blue_green_setting_standard_rollout_policy.dart';

class const GetClusterNodePoolUpgradeSettingBlueGreenSetting({
  /// Autoscaled rollout policy for blue-green upgrade.
  required final pulumi.Input<
    List<
      GetClusterNodePoolUpgradeSettingBlueGreenSettingAutoscaledRolloutPolicy
    >
  >
  autoscaledRolloutPolicies,

  /// Time needed after draining entire blue pool. After this period, blue pool will be cleaned up.
  required final pulumi.Input<String> nodePoolSoakDuration,

  /// Standard rollout policy is the default policy for blue-green.
  required final pulumi.Input<
    List<GetClusterNodePoolUpgradeSettingBlueGreenSettingStandardRolloutPolicy>
  >
  standardRolloutPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaledRolloutPolicies':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolUpgradeSettingBlueGreenSettingAutoscaledRolloutPolicy
            >,
            List<Map<String, dynamic>>
          >(
            autoscaledRolloutPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolUpgradeSettingBlueGreenSettingAutoscaledRolloutPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodePoolSoakDuration': nodePoolSoakDuration,
      'standardRolloutPolicies':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolUpgradeSettingBlueGreenSettingStandardRolloutPolicy
            >,
            List<Map<String, dynamic>>
          >(
            standardRolloutPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolUpgradeSettingBlueGreenSettingStandardRolloutPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaledRolloutPolicies: pulumi.decodeInput(
        map['autoscaledRolloutPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolUpgradeSettingBlueGreenSettingAutoscaledRolloutPolicy
              .fromMap,
        ),
      ),
      nodePoolSoakDuration: pulumi.decodeInput(
        map['nodePoolSoakDuration'],
        pulumi.decodeString,
      ),
      standardRolloutPolicies: pulumi.decodeInput(
        map['standardRolloutPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolUpgradeSettingBlueGreenSettingStandardRolloutPolicy
              .fromMap,
        ),
      ),
    );
  }
}
