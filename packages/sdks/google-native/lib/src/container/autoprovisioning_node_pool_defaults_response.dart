// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_management_response.dart';
import 'shielded_instance_config_response.dart';
import 'upgrade_settings_response.dart';

/// AutoprovisioningNodePoolDefaults contains defaults for a node pool created by NAP.
class const AutoprovisioningNodePoolDefaultsResponse({
  /// The Customer Managed Encryption Key used to encrypt the boot disk attached to each node in the node pool. This should be of the form projects/[KEY_PROJECT_ID]/locations/[LOCATION]/keyRings/[RING_NAME]/cryptoKeys/[KEY_NAME]. For more information about protecting resources with Cloud KMS Keys please see: https://cloud.google.com/compute/docs/disks/customer-managed-encryption
  required final pulumi.Input<String> bootDiskKmsKey,

  /// Size of the disk attached to each node, specified in GB. The smallest allowed disk size is 10GB. If unspecified, the default disk size is 100GB.
  required final pulumi.Input<int> diskSizeGb,

  /// Type of the disk attached to each node (e.g. 'pd-standard', 'pd-ssd' or 'pd-balanced') If unspecified, the default disk type is 'pd-standard'
  required final pulumi.Input<String> diskType,

  /// The image type to use for NAP created node. Please see https://cloud.google.com/kubernetes-engine/docs/concepts/node-images for available image types.
  required final pulumi.Input<String> imageType,

  /// Enable or disable Kubelet read only port.
  required final pulumi.Input<bool> insecureKubeletReadonlyPortEnabled,

  /// Specifies the node management options for NAP created node-pools.
  required final pulumi.Input<NodeManagementResponse> management,

  /// Deprecated. Minimum CPU platform to be used for NAP created node pools. The instance may be scheduled on the specified or newer CPU platform. Applicable values are the friendly names of CPU platforms, such as minCpuPlatform: Intel Haswell or minCpuPlatform: Intel Sandy Bridge. For more information, read [how to specify min CPU platform](https://cloud.google.com/compute/docs/instances/specify-min-cpu-platform). This field is deprecated, min_cpu_platform should be specified using `cloud.google.com/requested-min-cpu-platform` label selector on the pod. To unset the min cpu platform field pass "automatic" as field value.
  required final pulumi.Input<String> minCpuPlatform,

  /// Scopes that are used by NAP when creating node pools.
  required final pulumi.Input<List<String>> oauthScopes,

  /// The Google Cloud Platform Service Account to be used by the node VMs.
  required final pulumi.Input<String> serviceAccount,

  /// Shielded Instance options.
  required final pulumi.Input<ShieldedInstanceConfigResponse>
  shieldedInstanceConfig,

  /// Specifies the upgrade settings for NAP created node pools
  required final pulumi.Input<UpgradeSettingsResponse> upgradeSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDiskKmsKey': bootDiskKmsKey,
      'diskSizeGb': diskSizeGb,
      'diskType': diskType,
      'imageType': imageType,
      'insecureKubeletReadonlyPortEnabled': insecureKubeletReadonlyPortEnabled,
      'management':
          pulumi.Input.mapInputValue<
            NodeManagementResponse,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'minCpuPlatform': minCpuPlatform,
      'oauthScopes': oauthScopes,
      'serviceAccount': serviceAccount,
      'shieldedInstanceConfig':
          pulumi.Input.mapInputValue<
            ShieldedInstanceConfigResponse,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'upgradeSettings':
          pulumi.Input.mapInputValue<
            UpgradeSettingsResponse,
            Map<String, dynamic>
          >(upgradeSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootDiskKmsKey: pulumi.decodeInput(
        map['bootDiskKmsKey'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeInt),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      imageType: pulumi.decodeInput(map['imageType'], pulumi.decodeString),
      insecureKubeletReadonlyPortEnabled: pulumi.decodeInput(
        map['insecureKubeletReadonlyPortEnabled'],
        pulumi.decodeBool,
      ),
      management: pulumi.decodeObjectInput(
        map['management'],
        NodeManagementResponse.fromMap,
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
      shieldedInstanceConfig: pulumi.decodeObjectInput(
        map['shieldedInstanceConfig'],
        ShieldedInstanceConfigResponse.fromMap,
      ),
      upgradeSettings: pulumi.decodeObjectInput(
        map['upgradeSettings'],
        UpgradeSettingsResponse.fromMap,
      ),
    );
  }
}
