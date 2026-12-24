// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_cluster_autoscaling_auto_provisioning_default_management.dart';
import 'get_cluster_cluster_autoscaling_auto_provisioning_default_shielded_instance_config.dart';
import 'get_cluster_cluster_autoscaling_auto_provisioning_default_upgrade_setting.dart';

class const GetClusterClusterAutoscalingAutoProvisioningDefault({
  /// The Customer Managed Encryption Key used to encrypt the boot disk attached to each node in the node pool.
  required final pulumi.Input<String> bootDiskKmsKey,

  /// Size of the disk attached to each node, specified in GB. The smallest allowed disk size is 10GB.
  required final pulumi.Input<int> diskSize,

  /// Type of the disk attached to each node.
  required final pulumi.Input<String> diskType,

  /// The default image type used by NAP once a new node pool is being created.
  required final pulumi.Input<String> imageType,

  /// NodeManagement configuration for this NodePool.
  required final pulumi.Input<
    List<GetClusterClusterAutoscalingAutoProvisioningDefaultManagement>
  >
  managements,

  /// Minimum CPU platform to be used by this instance. The instance may be scheduled on the specified or newer CPU platform. Applicable values are the friendly names of CPU platforms, such as Intel Haswell.
  required final pulumi.Input<String> minCpuPlatform,

  /// Scopes that are used by NAP when creating node pools.
  required final pulumi.Input<List<String>> oauthScopes,

  /// The Google Cloud Platform Service Account to be used by the node VMs.
  required final pulumi.Input<String> serviceAccount,

  /// Shielded Instance options.
  required final pulumi.Input<
    List<
      GetClusterClusterAutoscalingAutoProvisioningDefaultShieldedInstanceConfig
    >
  >
  shieldedInstanceConfigs,

  /// Specifies the upgrade settings for NAP created node pools
  required final pulumi.Input<
    List<GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSetting>
  >
  upgradeSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDiskKmsKey': bootDiskKmsKey,
      'diskSize': diskSize,
      'diskType': diskType,
      'imageType': imageType,
      'managements':
          pulumi.Input.mapInputValue<
            List<GetClusterClusterAutoscalingAutoProvisioningDefaultManagement>,
            List<Map<String, dynamic>>
          >(
            managements,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterClusterAutoscalingAutoProvisioningDefaultManagement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'minCpuPlatform': minCpuPlatform,
      'oauthScopes': oauthScopes,
      'serviceAccount': serviceAccount,
      'shieldedInstanceConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterClusterAutoscalingAutoProvisioningDefaultShieldedInstanceConfig
            >,
            List<Map<String, dynamic>>
          >(
            shieldedInstanceConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterClusterAutoscalingAutoProvisioningDefaultShieldedInstanceConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'upgradeSettings':
          pulumi.Input.mapInputValue<
            List<
              GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSetting
            >,
            List<Map<String, dynamic>>
          >(
            upgradeSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootDiskKmsKey: pulumi.decodeInput(
        map['bootDiskKmsKey'],
        pulumi.decodeString,
      ),
      diskSize: pulumi.decodeInput(map['diskSize'], pulumi.decodeInt),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      imageType: pulumi.decodeInput(map['imageType'], pulumi.decodeString),
      managements: pulumi.decodeInput(
        map['managements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterClusterAutoscalingAutoProvisioningDefaultManagement.fromMap,
        ),
      ),
      minCpuPlatform: pulumi.decodeInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      oauthScopes: pulumi.decodeInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      shieldedInstanceConfigs: pulumi.decodeInput(
        map['shieldedInstanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterClusterAutoscalingAutoProvisioningDefaultShieldedInstanceConfig
              .fromMap,
        ),
      ),
      upgradeSettings: pulumi.decodeInput(
        map['upgradeSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterClusterAutoscalingAutoProvisioningDefaultUpgradeSetting
              .fromMap,
        ),
      ),
    );
  }
}
