// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_cluster_autoscaling_auto_provisioning_default_upgrade_setting_blue_green_setting.dart';

class const GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSetting({
  /// Settings for blue-green upgrade strategy.
  required final pulumi.Input<
    List<
      GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSettingBlueGreenSetting
    >
  >
  blueGreenSettings,

  /// The maximum number of nodes that can be created beyond the current size of the node pool during the upgrade process.
  required final pulumi.Input<int> maxSurge,

  /// The maximum number of nodes that can be simultaneously unavailable during the upgrade process.
  required final pulumi.Input<int> maxUnavailable,

  /// Update strategy of the node pool.
  required final pulumi.Input<String> strategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueGreenSettings':
          pulumi.Input.mapInputValue<
            List<
              GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSettingBlueGreenSetting
            >,
            List<Map<String, dynamic>>
          >(
            blueGreenSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSettingBlueGreenSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxSurge': maxSurge,
      'maxUnavailable': maxUnavailable,
      'strategy': strategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueGreenSettings: pulumi.decodeInput(
        map['blueGreenSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSettingBlueGreenSetting
              .fromMap,
        ),
      ),
      maxSurge: pulumi.decodeInput(map['maxSurge'], pulumi.decodeInt),
      maxUnavailable: pulumi.decodeInput(
        map['maxUnavailable'],
        pulumi.decodeInt,
      ),
      strategy: pulumi.decodeInput(map['strategy'], pulumi.decodeString),
    );
  }
}
