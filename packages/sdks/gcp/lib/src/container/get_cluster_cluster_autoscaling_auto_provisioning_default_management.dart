// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_cluster_autoscaling_auto_provisioning_default_management_upgrade_option.dart';

class const GetClusterClusterAutoscalingAutoProvisioningDefaultManagement({
  /// Specifies whether the node auto-repair is enabled for the node pool. If enabled, the nodes in this node pool will be monitored and, if they fail health checks too many times, an automatic repair action will be triggered.
  required final pulumi.Input<bool> autoRepair,

  /// Specifies whether node auto-upgrade is enabled for the node pool. If enabled, node auto-upgrade helps keep the nodes in your node pool up to date with the latest release version of Kubernetes.
  required final pulumi.Input<bool> autoUpgrade,

  /// Specifies the Auto Upgrade knobs for the node pool.
  required final pulumi.Input<
    List<
      GetClusterClusterAutoscalingAutoProvisioningDefaultManagementUpgradeOption
    >
  >
  upgradeOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRepair': autoRepair,
      'autoUpgrade': autoUpgrade,
      'upgradeOptions':
          pulumi.Input.mapInputValue<
            List<
              GetClusterClusterAutoscalingAutoProvisioningDefaultManagementUpgradeOption
            >,
            List<Map<String, dynamic>>
          >(
            upgradeOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterClusterAutoscalingAutoProvisioningDefaultManagementUpgradeOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRepair: pulumi.decodeInput(map['autoRepair'], pulumi.decodeBool),
      autoUpgrade: pulumi.decodeInput(map['autoUpgrade'], pulumi.decodeBool),
      upgradeOptions: pulumi.decodeInput(
        map['upgradeOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterClusterAutoscalingAutoProvisioningDefaultManagementUpgradeOption
              .fromMap,
        ),
      ),
    );
  }
}
