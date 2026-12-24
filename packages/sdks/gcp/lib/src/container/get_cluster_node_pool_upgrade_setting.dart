// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_upgrade_setting_blue_green_setting.dart';

class const GetClusterNodePoolUpgradeSetting({
  /// Settings for BlueGreen node pool upgrade.
  required final pulumi.Input<
    List<GetClusterNodePoolUpgradeSettingBlueGreenSetting>
  >
  blueGreenSettings,

  /// The number of additional nodes that can be added to the node pool during an upgrade. Increasing maxSurge raises the number of nodes that can be upgraded simultaneously. Can be set to 0 or greater.
  required final pulumi.Input<int> maxSurge,

  /// The number of nodes that can be simultaneously unavailable during an upgrade. Increasing maxUnavailable raises the number of nodes that can be upgraded in parallel. Can be set to 0 or greater.
  required final pulumi.Input<int> maxUnavailable,

  /// Update strategy for the given nodepool.
  required final pulumi.Input<String> strategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueGreenSettings':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolUpgradeSettingBlueGreenSetting>,
            List<Map<String, dynamic>>
          >(
            blueGreenSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolUpgradeSettingBlueGreenSetting,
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
          GetClusterNodePoolUpgradeSettingBlueGreenSetting.fromMap,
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
