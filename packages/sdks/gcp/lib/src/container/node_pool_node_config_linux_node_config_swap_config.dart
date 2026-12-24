// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_node_config_linux_node_config_swap_config_boot_disk_profile.dart';
import 'node_pool_node_config_linux_node_config_swap_config_dedicated_local_ssd_profile.dart';
import 'node_pool_node_config_linux_node_config_swap_config_encryption_config.dart';
import 'node_pool_node_config_linux_node_config_swap_config_ephemeral_local_ssd_profile.dart';

class const NodePoolNodeConfigLinuxNodeConfigSwapConfig({
  /// Swap on the node's boot disk.
  final pulumi.Input<
    NodePoolNodeConfigLinuxNodeConfigSwapConfigBootDiskProfile?
  >?
  bootDiskProfile,

  /// Provisions a new, separate local NVMe SSD exclusively for swap.
  final pulumi.Input<
    NodePoolNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile?
  >?
  dedicatedLocalSsdProfile,

  /// Enables or disables swap for the node pool.
  final pulumi.Input<bool?>? enabled,

  /// If omitted, swap space is encrypted by default.
  final pulumi.Input<
    NodePoolNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig?
  >?
  encryptionConfig,

  /// Swap on the local SSD shared with pod ephemeral storage.
  final pulumi.Input<
    NodePoolNodeConfigLinuxNodeConfigSwapConfigEphemeralLocalSsdProfile?
  >?
  ephemeralLocalSsdProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDiskProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigLinuxNodeConfigSwapConfigBootDiskProfile,
            Map<String, dynamic>
          >(bootDiskProfile, (value) => value.toMap()),
      'dedicatedLocalSsdProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile,
            Map<String, dynamic>
          >(dedicatedLocalSsdProfile, (value) => value.toMap()),
      'enabled': ?enabled,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'ephemeralLocalSsdProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigLinuxNodeConfigSwapConfigEphemeralLocalSsdProfile,
            Map<String, dynamic>
          >(ephemeralLocalSsdProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootDiskProfile: pulumi.decodeOptionalObjectInput(
        map['bootDiskProfile'],
        NodePoolNodeConfigLinuxNodeConfigSwapConfigBootDiskProfile.fromMap,
      ),
      dedicatedLocalSsdProfile: pulumi.decodeOptionalObjectInput(
        map['dedicatedLocalSsdProfile'],
        NodePoolNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile
            .fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        NodePoolNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig.fromMap,
      ),
      ephemeralLocalSsdProfile: pulumi.decodeOptionalObjectInput(
        map['ephemeralLocalSsdProfile'],
        NodePoolNodeConfigLinuxNodeConfigSwapConfigEphemeralLocalSsdProfile
            .fromMap,
      ),
    );
  }
}
