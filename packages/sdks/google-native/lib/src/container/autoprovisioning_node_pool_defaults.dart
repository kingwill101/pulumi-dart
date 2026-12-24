// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_management.dart';
import 'shielded_instance_config.dart';
import 'upgrade_settings.dart';

/// AutoprovisioningNodePoolDefaults contains defaults for a node pool created by NAP.
class const AutoprovisioningNodePoolDefaults({
  /// The Customer Managed Encryption Key used to encrypt the boot disk attached to each node in the node pool. This should be of the form projects/[KEY_PROJECT_ID]/locations/[LOCATION]/keyRings/[RING_NAME]/cryptoKeys/[KEY_NAME]. For more information about protecting resources with Cloud KMS Keys please see: https://cloud.google.com/compute/docs/disks/customer-managed-encryption
  final pulumi.Input<String?>? bootDiskKmsKey,

  /// Size of the disk attached to each node, specified in GB. The smallest allowed disk size is 10GB. If unspecified, the default disk size is 100GB.
  final pulumi.Input<int?>? diskSizeGb,

  /// Type of the disk attached to each node (e.g. 'pd-standard', 'pd-ssd' or 'pd-balanced') If unspecified, the default disk type is 'pd-standard'
  final pulumi.Input<String?>? diskType,

  /// The image type to use for NAP created node. Please see https://cloud.google.com/kubernetes-engine/docs/concepts/node-images for available image types.
  final pulumi.Input<String?>? imageType,

  /// Enable or disable Kubelet read only port.
  final pulumi.Input<bool?>? insecureKubeletReadonlyPortEnabled,

  /// Specifies the node management options for NAP created node-pools.
  final pulumi.Input<NodeManagement?>? management,

  /// Deprecated. Minimum CPU platform to be used for NAP created node pools. The instance may be scheduled on the specified or newer CPU platform. Applicable values are the friendly names of CPU platforms, such as minCpuPlatform: Intel Haswell or minCpuPlatform: Intel Sandy Bridge. For more information, read [how to specify min CPU platform](https://cloud.google.com/compute/docs/instances/specify-min-cpu-platform). This field is deprecated, min_cpu_platform should be specified using `cloud.google.com/requested-min-cpu-platform` label selector on the pod. To unset the min cpu platform field pass "automatic" as field value.
  final pulumi.Input<String?>? minCpuPlatform,

  /// Scopes that are used by NAP when creating node pools.
  final pulumi.Input<List<String>?>? oauthScopes,

  /// The Google Cloud Platform Service Account to be used by the node VMs.
  final pulumi.Input<String?>? serviceAccount,

  /// Shielded Instance options.
  final pulumi.Input<ShieldedInstanceConfig?>? shieldedInstanceConfig,

  /// Specifies the upgrade settings for NAP created node pools
  final pulumi.Input<UpgradeSettings?>? upgradeSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDiskKmsKey': ?bootDiskKmsKey,
      'diskSizeGb': ?diskSizeGb,
      'diskType': ?diskType,
      'imageType': ?imageType,
      'insecureKubeletReadonlyPortEnabled': ?insecureKubeletReadonlyPortEnabled,
      'management':
          ?pulumi.Input.mapOptionalInputValue<
            NodeManagement,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'minCpuPlatform': ?minCpuPlatform,
      'oauthScopes': ?oauthScopes,
      'serviceAccount': ?serviceAccount,
      'shieldedInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ShieldedInstanceConfig,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'upgradeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeSettings,
            Map<String, dynamic>
          >(upgradeSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootDiskKmsKey: pulumi.decodeOptionalInput(
        map['bootDiskKmsKey'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
      imageType: pulumi.decodeOptionalInput(
        map['imageType'],
        pulumi.decodeString,
      ),
      insecureKubeletReadonlyPortEnabled: pulumi.decodeOptionalInput(
        map['insecureKubeletReadonlyPortEnabled'],
        pulumi.decodeBool,
      ),
      management: pulumi.decodeOptionalObjectInput(
        map['management'],
        NodeManagement.fromMap,
      ),
      minCpuPlatform: pulumi.decodeOptionalInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      oauthScopes: pulumi.decodeOptionalInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      shieldedInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['shieldedInstanceConfig'],
        ShieldedInstanceConfig.fromMap,
      ),
      upgradeSettings: pulumi.decodeOptionalObjectInput(
        map['upgradeSettings'],
        UpgradeSettings.fromMap,
      ),
    );
  }
}
