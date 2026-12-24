// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_node_config_linux_node_config_swap_config_boot_disk_profile.dart';
import 'get_cluster_node_pool_node_config_linux_node_config_swap_config_dedicated_local_ssd_profile.dart';
import 'get_cluster_node_pool_node_config_linux_node_config_swap_config_encryption_config.dart';
import 'get_cluster_node_pool_node_config_linux_node_config_swap_config_ephemeral_local_ssd_profile.dart';

class const GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfig({
  /// Swap on the node's boot disk.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigBootDiskProfile>
  >
  bootDiskProfiles,

  /// Provisions a new, separate local NVMe SSD exclusively for swap.
  required final pulumi.Input<
    List<
      GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile
    >
  >
  dedicatedLocalSsdProfiles,

  /// Enables or disables swap for the node pool.
  required final pulumi.Input<bool> enabled,

  /// If omitted, swap space is encrypted by default.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig>
  >
  encryptionConfigs,

  /// Swap on the local SSD shared with pod ephemeral storage.
  required final pulumi.Input<
    List<
      GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigEphemeralLocalSsdProfile
    >
  >
  ephemeralLocalSsdProfiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDiskProfiles':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigBootDiskProfile
            >,
            List<Map<String, dynamic>>
          >(
            bootDiskProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigBootDiskProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dedicatedLocalSsdProfiles':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile
            >,
            List<Map<String, dynamic>>
          >(
            dedicatedLocalSsdProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'encryptionConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig
            >,
            List<Map<String, dynamic>>
          >(
            encryptionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ephemeralLocalSsdProfiles':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigEphemeralLocalSsdProfile
            >,
            List<Map<String, dynamic>>
          >(
            ephemeralLocalSsdProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigEphemeralLocalSsdProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootDiskProfiles: pulumi.decodeInput(
        map['bootDiskProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigBootDiskProfile
              .fromMap,
        ),
      ),
      dedicatedLocalSsdProfiles: pulumi.decodeInput(
        map['dedicatedLocalSsdProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile
              .fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      encryptionConfigs: pulumi.decodeInput(
        map['encryptionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig
              .fromMap,
        ),
      ),
      ephemeralLocalSsdProfiles: pulumi.decodeInput(
        map['ephemeralLocalSsdProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigEphemeralLocalSsdProfile
              .fromMap,
        ),
      ),
    );
  }
}
