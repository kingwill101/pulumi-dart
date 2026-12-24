// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_management_response_container_v1beta1.dart';
import 'shielded_instance_config_response_container_v1beta1.dart';
import 'upgrade_settings_response_container_v1beta1.dart';

/// AutoprovisioningNodePoolDefaults contains defaults for a node pool created by NAP.
class const AutoprovisioningNodePoolDefaultsResponseContainerV1beta1({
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

  /// NodeManagement configuration for this NodePool.
  required final pulumi.Input<NodeManagementResponseContainerV1beta1>
  management,

  /// Deprecated. Minimum CPU platform to be used for NAP created node pools. The instance may be scheduled on the specified or newer CPU platform. Applicable values are the friendly names of CPU platforms, such as minCpuPlatform: Intel Haswell or minCpuPlatform: Intel Sandy Bridge. For more information, read [how to specify min CPU platform](https://cloud.google.com/compute/docs/instances/specify-min-cpu-platform). This field is deprecated, min_cpu_platform should be specified using `cloud.google.com/requested-min-cpu-platform` label selector on the pod. To unset the min cpu platform field pass "automatic" as field value.
  required final pulumi.Input<String> minCpuPlatform,

  /// The set of Google API scopes to be made available on all of the node VMs under the "default" service account. The following scopes are recommended, but not required, and by default are not included: * `https://www.googleapis.com/auth/compute` is required for mounting persistent storage on your nodes. * `https://www.googleapis.com/auth/devstorage.read_only` is required for communicating with **gcr.io** (the [Google Container Registry](https://cloud.google.com/container-registry/)). If unspecified, no scopes are added, unless Cloud Logging or Cloud Monitoring are enabled, in which case their required scopes will be added.
  required final pulumi.Input<List<String>> oauthScopes,

  /// The Google Cloud Platform Service Account to be used by the node VMs. Specify the email address of the Service Account; otherwise, if no Service Account is specified, the "default" service account is used.
  required final pulumi.Input<String> serviceAccount,

  /// Shielded Instance options.
  required final pulumi.Input<ShieldedInstanceConfigResponseContainerV1beta1>
  shieldedInstanceConfig,

  /// Upgrade settings control disruption and speed of the upgrade.
  required final pulumi.Input<UpgradeSettingsResponseContainerV1beta1>
  upgradeSettings,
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
            NodeManagementResponseContainerV1beta1,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'minCpuPlatform': minCpuPlatform,
      'oauthScopes': oauthScopes,
      'serviceAccount': serviceAccount,
      'shieldedInstanceConfig':
          pulumi.Input.mapInputValue<
            ShieldedInstanceConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'upgradeSettings':
          pulumi.Input.mapInputValue<
            UpgradeSettingsResponseContainerV1beta1,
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
        NodeManagementResponseContainerV1beta1.fromMap,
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
        ShieldedInstanceConfigResponseContainerV1beta1.fromMap,
      ),
      upgradeSettings: pulumi.decodeObjectInput(
        map['upgradeSettings'],
        UpgradeSettingsResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
