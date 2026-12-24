// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_config_linux_node_config_swap_config_boot_disk_profile.dart';
import 'get_cluster_node_config_linux_node_config_swap_config_dedicated_local_ssd_profile.dart';
import 'get_cluster_node_config_linux_node_config_swap_config_encryption_config.dart';
import 'get_cluster_node_config_linux_node_config_swap_config_ephemeral_local_ssd_profile.dart';

class const GetClusterNodeConfigLinuxNodeConfigSwapConfig({
  /// Swap on the node's boot disk.
  required final pulumi.Input<
    List<GetClusterNodeConfigLinuxNodeConfigSwapConfigBootDiskProfile>
  >
  bootDiskProfiles,

  /// Provisions a new, separate local NVMe SSD exclusively for swap.
  required final pulumi.Input<
    List<GetClusterNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile>
  >
  dedicatedLocalSsdProfiles,

  /// Enables or disables swap for the node pool.
  required final pulumi.Input<bool> enabled,

  /// If omitted, swap space is encrypted by default.
  required final pulumi.Input<
    List<GetClusterNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig>
  >
  encryptionConfigs,

  /// Swap on the local SSD shared with pod ephemeral storage.
  required final pulumi.Input<
    List<GetClusterNodeConfigLinuxNodeConfigSwapConfigEphemeralLocalSsdProfile>
  >
  ephemeralLocalSsdProfiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDiskProfiles':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigLinuxNodeConfigSwapConfigBootDiskProfile>,
            List<Map<String, dynamic>>
          >(
            bootDiskProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigLinuxNodeConfigSwapConfigBootDiskProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dedicatedLocalSsdProfiles':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile
            >,
            List<Map<String, dynamic>>
          >(
            dedicatedLocalSsdProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'encryptionConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig>,
            List<Map<String, dynamic>>
          >(
            encryptionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ephemeralLocalSsdProfiles':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodeConfigLinuxNodeConfigSwapConfigEphemeralLocalSsdProfile
            >,
            List<Map<String, dynamic>>
          >(
            ephemeralLocalSsdProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigLinuxNodeConfigSwapConfigEphemeralLocalSsdProfile,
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
          GetClusterNodeConfigLinuxNodeConfigSwapConfigBootDiskProfile.fromMap,
        ),
      ),
      dedicatedLocalSsdProfiles: pulumi.decodeInput(
        map['dedicatedLocalSsdProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile
              .fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      encryptionConfigs: pulumi.decodeInput(
        map['encryptionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig.fromMap,
        ),
      ),
      ephemeralLocalSsdProfiles: pulumi.decodeInput(
        map['ephemeralLocalSsdProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigLinuxNodeConfigSwapConfigEphemeralLocalSsdProfile
              .fromMap,
        ),
      ),
    );
  }
}
