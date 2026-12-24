// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_config_advanced_machine_feature.dart';
import 'get_cluster_node_config_boot_disk.dart';
import 'get_cluster_node_config_confidential_node.dart';
import 'get_cluster_node_config_containerd_config.dart';
import 'get_cluster_node_config_effective_taint.dart';
import 'get_cluster_node_config_ephemeral_storage_config.dart';
import 'get_cluster_node_config_ephemeral_storage_local_ssd_config.dart';
import 'get_cluster_node_config_fast_socket.dart';
import 'get_cluster_node_config_gcfs_config.dart';
import 'get_cluster_node_config_guest_accelerator.dart';
import 'get_cluster_node_config_gvnic.dart';
import 'get_cluster_node_config_host_maintenance_policy.dart';
import 'get_cluster_node_config_kubelet_config.dart';
import 'get_cluster_node_config_linux_node_config.dart';
import 'get_cluster_node_config_local_nvme_ssd_block_config.dart';
import 'get_cluster_node_config_node_image_config.dart';
import 'get_cluster_node_config_reservation_affinity.dart';
import 'get_cluster_node_config_sandbox_config.dart';
import 'get_cluster_node_config_secondary_boot_disk.dart';
import 'get_cluster_node_config_shielded_instance_config.dart';
import 'get_cluster_node_config_sole_tenant_config.dart';
import 'get_cluster_node_config_taint.dart';
import 'get_cluster_node_config_taint_config.dart';
import 'get_cluster_node_config_windows_node_config.dart';
import 'get_cluster_node_config_workload_metadata_config.dart';

class const GetClusterNodeConfig({
  /// Specifies options for controlling advanced machine features.
  required final pulumi.Input<List<GetClusterNodeConfigAdvancedMachineFeature>>
  advancedMachineFeatures,

  /// The Customer Managed Encryption Key used to encrypt the boot disk attached to each node in the node pool.
  required final pulumi.Input<String> bootDiskKmsKey,

  /// Boot disk configuration for node pools nodes.
  required final pulumi.Input<List<GetClusterNodeConfigBootDisk>> bootDisks,

  /// Configuration for the confidential nodes feature, which makes nodes run on confidential VMs.
  required final pulumi.Input<List<GetClusterNodeConfigConfidentialNode>>
  confidentialNodes,

  /// Parameters for containerd configuration.
  required final pulumi.Input<List<GetClusterNodeConfigContainerdConfig>>
  containerdConfigs,

  /// Size of the disk attached to each node, specified in GB. The smallest allowed disk size is 10GB.
  required final pulumi.Input<int> diskSizeGb,

  /// Type of the disk attached to each node. Such as pd-standard, pd-balanced or pd-ssd
  required final pulumi.Input<String> diskType,

  /// List of kubernetes taints applied to each node.
  required final pulumi.Input<List<GetClusterNodeConfigEffectiveTaint>>
  effectiveTaints,

  /// If enabled boot disks are configured with confidential mode.
  required final pulumi.Input<bool> enableConfidentialStorage,

  /// Parameters for the ephemeral storage filesystem. If unspecified, ephemeral storage is backed by the boot disk.
  required final pulumi.Input<List<GetClusterNodeConfigEphemeralStorageConfig>>
  ephemeralStorageConfigs,

  /// Parameters for the ephemeral storage filesystem. If unspecified, ephemeral storage is backed by the boot disk.
  required final pulumi.Input<
    List<GetClusterNodeConfigEphemeralStorageLocalSsdConfig>
  >
  ephemeralStorageLocalSsdConfigs,

  /// Enable or disable NCCL Fast Socket in the node pool.
  required final pulumi.Input<List<GetClusterNodeConfigFastSocket>> fastSockets,

  /// Enables Flex Start provisioning model for the node pool
  required final pulumi.Input<bool> flexStart,

  /// GCFS configuration for this node.
  required final pulumi.Input<List<GetClusterNodeConfigGcfsConfig>> gcfsConfigs,

  /// The type of GPUDirect strategy to enable on the node.
  required final pulumi.Input<String> gpudirectStrategy,

  /// List of the type and count of accelerator cards attached to the instance.
  required final pulumi.Input<List<GetClusterNodeConfigGuestAccelerator>>
  guestAccelerators,

  /// Enable or disable gvnic in the node pool.
  required final pulumi.Input<List<GetClusterNodeConfigGvnic>> gvnics,

  /// The maintenance policy for the hosts on which the GKE VMs run on.
  required final pulumi.Input<List<GetClusterNodeConfigHostMaintenancePolicy>>
  hostMaintenancePolicies,

  /// The image type to use for this node. Note that for a given image type, the latest version of it will be used.
  required final pulumi.Input<String> imageType,

  /// Node kubelet configs.
  required final pulumi.Input<List<GetClusterNodeConfigKubeletConfig>>
  kubeletConfigs,

  /// The map of Kubernetes labels (key/value pairs) to be applied to each node. These will added in addition to any default label(s) that Kubernetes may apply to the node.
  required final pulumi.Input<Map<String, String>> labels,

  /// Parameters that can be configured on Linux nodes.
  required final pulumi.Input<List<GetClusterNodeConfigLinuxNodeConfig>>
  linuxNodeConfigs,

  /// Parameters for raw-block local NVMe SSDs.
  required final pulumi.Input<List<GetClusterNodeConfigLocalNvmeSsdBlockConfig>>
  localNvmeSsdBlockConfigs,

  /// The number of local SSD disks to be attached to the node.
  required final pulumi.Input<int> localSsdCount,

  /// LocalSsdEncryptionMode specified the method used for encrypting the local SSDs attached to the node.
  required final pulumi.Input<String> localSsdEncryptionMode,

  /// Type of logging agent that is used as the default value for node pools in the cluster. Valid values include DEFAULT and MAX_THROUGHPUT.
  required final pulumi.Input<String> loggingVariant,

  /// The name of a Google Compute Engine machine type.
  required final pulumi.Input<String> machineType,

  /// The runtime of each node in the node pool in seconds, terminated by 's'. Example: "3600s".
  required final pulumi.Input<String> maxRunDuration,

  /// The metadata key/value pairs assigned to instances in the cluster.
  required final pulumi.Input<Map<String, String>> metadata,

  /// Minimum CPU platform to be used by this instance. The instance may be scheduled on the specified or newer CPU platform.
  required final pulumi.Input<String> minCpuPlatform,

  /// Setting this field will assign instances of this pool to run on the specified node group. This is useful for running workloads on sole tenant nodes.
  required final pulumi.Input<String> nodeGroup,

  /// The node image configuration to use for this node pool.
  required final pulumi.Input<List<GetClusterNodeConfigNodeImageConfig>>
  nodeImageConfigs,

  /// The set of Google API scopes to be made available on all of the node VMs.
  required final pulumi.Input<List<String>> oauthScopes,

  /// Whether the nodes are created as preemptible VM instances.
  required final pulumi.Input<bool> preemptible,

  /// The reservation affinity configuration for the node pool.
  required final pulumi.Input<List<GetClusterNodeConfigReservationAffinity>>
  reservationAffinities,

  /// The GCE resource labels (a map of key/value pairs) to be applied to the node pool.
  required final pulumi.Input<Map<String, String>> resourceLabels,

  /// A map of resource manager tags. Resource manager tag keys and values have the same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456. The field is ignored (both PUT & PATCH) when empty.
  required final pulumi.Input<Map<String, String>> resourceManagerTags,

  /// Sandbox configuration for this node.
  required final pulumi.Input<List<GetClusterNodeConfigSandboxConfig>>
  sandboxConfigs,

  /// Secondary boot disks for preloading data or container images.
  required final pulumi.Input<List<GetClusterNodeConfigSecondaryBootDisk>>
  secondaryBootDisks,

  /// The Google Cloud Platform Service Account to be used by the node VMs.
  required final pulumi.Input<String> serviceAccount,

  /// Shielded Instance options.
  required final pulumi.Input<List<GetClusterNodeConfigShieldedInstanceConfig>>
  shieldedInstanceConfigs,

  /// Node affinity options for sole tenant node pools.
  required final pulumi.Input<List<GetClusterNodeConfigSoleTenantConfig>>
  soleTenantConfigs,

  /// Whether the nodes are created as spot VM instances.
  required final pulumi.Input<bool> spot,

  /// The list of Storage Pools where boot disks are provisioned.
  required final pulumi.Input<List<String>> storagePools,

  /// The list of instance tags applied to all nodes.
  required final pulumi.Input<List<String>> tags,

  /// Taint configuration for this node.
  required final pulumi.Input<List<GetClusterNodeConfigTaintConfig>>
  taintConfigs,

  /// List of Kubernetes taints to be applied to each node.
  required final pulumi.Input<List<GetClusterNodeConfigTaint>> taints,

  /// Parameters that can be configured on Windows nodes.
  required final pulumi.Input<List<GetClusterNodeConfigWindowsNodeConfig>>
  windowsNodeConfigs,

  /// The workload metadata configuration for this node.
  required final pulumi.Input<List<GetClusterNodeConfigWorkloadMetadataConfig>>
  workloadMetadataConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedMachineFeatures':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigAdvancedMachineFeature>,
            List<Map<String, dynamic>>
          >(
            advancedMachineFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigAdvancedMachineFeature,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootDiskKmsKey': bootDiskKmsKey,
      'bootDisks':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigBootDisk>,
            List<Map<String, dynamic>>
          >(
            bootDisks,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigBootDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'confidentialNodes':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigConfidentialNode>,
            List<Map<String, dynamic>>
          >(
            confidentialNodes,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigConfidentialNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containerdConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigContainerdConfig>,
            List<Map<String, dynamic>>
          >(
            containerdConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigContainerdConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskSizeGb': diskSizeGb,
      'diskType': diskType,
      'effectiveTaints':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigEffectiveTaint>,
            List<Map<String, dynamic>>
          >(
            effectiveTaints,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigEffectiveTaint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableConfidentialStorage': enableConfidentialStorage,
      'ephemeralStorageConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigEphemeralStorageConfig>,
            List<Map<String, dynamic>>
          >(
            ephemeralStorageConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigEphemeralStorageConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ephemeralStorageLocalSsdConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigEphemeralStorageLocalSsdConfig>,
            List<Map<String, dynamic>>
          >(
            ephemeralStorageLocalSsdConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigEphemeralStorageLocalSsdConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fastSockets':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigFastSocket>,
            List<Map<String, dynamic>>
          >(
            fastSockets,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigFastSocket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'flexStart': flexStart,
      'gcfsConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigGcfsConfig>,
            List<Map<String, dynamic>>
          >(
            gcfsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigGcfsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gpudirectStrategy': gpudirectStrategy,
      'guestAccelerators':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigGuestAccelerator>,
            List<Map<String, dynamic>>
          >(
            guestAccelerators,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigGuestAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gvnics':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigGvnic>,
            List<Map<String, dynamic>>
          >(
            gvnics,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigGvnic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostMaintenancePolicies':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigHostMaintenancePolicy>,
            List<Map<String, dynamic>>
          >(
            hostMaintenancePolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigHostMaintenancePolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'imageType': imageType,
      'kubeletConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigKubeletConfig>,
            List<Map<String, dynamic>>
          >(
            kubeletConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigKubeletConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': labels,
      'linuxNodeConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigLinuxNodeConfig>,
            List<Map<String, dynamic>>
          >(
            linuxNodeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigLinuxNodeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localNvmeSsdBlockConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigLocalNvmeSsdBlockConfig>,
            List<Map<String, dynamic>>
          >(
            localNvmeSsdBlockConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigLocalNvmeSsdBlockConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localSsdCount': localSsdCount,
      'localSsdEncryptionMode': localSsdEncryptionMode,
      'loggingVariant': loggingVariant,
      'machineType': machineType,
      'maxRunDuration': maxRunDuration,
      'metadata': metadata,
      'minCpuPlatform': minCpuPlatform,
      'nodeGroup': nodeGroup,
      'nodeImageConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigNodeImageConfig>,
            List<Map<String, dynamic>>
          >(
            nodeImageConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigNodeImageConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'oauthScopes': oauthScopes,
      'preemptible': preemptible,
      'reservationAffinities':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigReservationAffinity>,
            List<Map<String, dynamic>>
          >(
            reservationAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigReservationAffinity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceLabels': resourceLabels,
      'resourceManagerTags': resourceManagerTags,
      'sandboxConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigSandboxConfig>,
            List<Map<String, dynamic>>
          >(
            sandboxConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigSandboxConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secondaryBootDisks':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigSecondaryBootDisk>,
            List<Map<String, dynamic>>
          >(
            secondaryBootDisks,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigSecondaryBootDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccount': serviceAccount,
      'shieldedInstanceConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigShieldedInstanceConfig>,
            List<Map<String, dynamic>>
          >(
            shieldedInstanceConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigShieldedInstanceConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'soleTenantConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigSoleTenantConfig>,
            List<Map<String, dynamic>>
          >(
            soleTenantConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigSoleTenantConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spot': spot,
      'storagePools': storagePools,
      'tags': tags,
      'taintConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigTaintConfig>,
            List<Map<String, dynamic>>
          >(
            taintConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigTaintConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'taints':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigTaint>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigTaint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'windowsNodeConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigWindowsNodeConfig>,
            List<Map<String, dynamic>>
          >(
            windowsNodeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigWindowsNodeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workloadMetadataConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigWorkloadMetadataConfig>,
            List<Map<String, dynamic>>
          >(
            workloadMetadataConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigWorkloadMetadataConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedMachineFeatures: pulumi.decodeInput(
        map['advancedMachineFeatures'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigAdvancedMachineFeature.fromMap,
        ),
      ),
      bootDiskKmsKey: pulumi.decodeInput(
        map['bootDiskKmsKey'],
        pulumi.decodeString,
      ),
      bootDisks: pulumi.decodeInput(
        map['bootDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigBootDisk.fromMap,
        ),
      ),
      confidentialNodes: pulumi.decodeInput(
        map['confidentialNodes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigConfidentialNode.fromMap,
        ),
      ),
      containerdConfigs: pulumi.decodeInput(
        map['containerdConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigContainerdConfig.fromMap,
        ),
      ),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeInt),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      effectiveTaints: pulumi.decodeInput(
        map['effectiveTaints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigEffectiveTaint.fromMap,
        ),
      ),
      enableConfidentialStorage: pulumi.decodeInput(
        map['enableConfidentialStorage'],
        pulumi.decodeBool,
      ),
      ephemeralStorageConfigs: pulumi.decodeInput(
        map['ephemeralStorageConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigEphemeralStorageConfig.fromMap,
        ),
      ),
      ephemeralStorageLocalSsdConfigs: pulumi.decodeInput(
        map['ephemeralStorageLocalSsdConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigEphemeralStorageLocalSsdConfig.fromMap,
        ),
      ),
      fastSockets: pulumi.decodeInput(
        map['fastSockets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigFastSocket.fromMap,
        ),
      ),
      flexStart: pulumi.decodeInput(map['flexStart'], pulumi.decodeBool),
      gcfsConfigs: pulumi.decodeInput(
        map['gcfsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigGcfsConfig.fromMap,
        ),
      ),
      gpudirectStrategy: pulumi.decodeInput(
        map['gpudirectStrategy'],
        pulumi.decodeString,
      ),
      guestAccelerators: pulumi.decodeInput(
        map['guestAccelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigGuestAccelerator.fromMap,
        ),
      ),
      gvnics: pulumi.decodeInput(
        map['gvnics'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterNodeConfigGvnic.fromMap),
      ),
      hostMaintenancePolicies: pulumi.decodeInput(
        map['hostMaintenancePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigHostMaintenancePolicy.fromMap,
        ),
      ),
      imageType: pulumi.decodeInput(map['imageType'], pulumi.decodeString),
      kubeletConfigs: pulumi.decodeInput(
        map['kubeletConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigKubeletConfig.fromMap,
        ),
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      linuxNodeConfigs: pulumi.decodeInput(
        map['linuxNodeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigLinuxNodeConfig.fromMap,
        ),
      ),
      localNvmeSsdBlockConfigs: pulumi.decodeInput(
        map['localNvmeSsdBlockConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigLocalNvmeSsdBlockConfig.fromMap,
        ),
      ),
      localSsdCount: pulumi.decodeInput(map['localSsdCount'], pulumi.decodeInt),
      localSsdEncryptionMode: pulumi.decodeInput(
        map['localSsdEncryptionMode'],
        pulumi.decodeString,
      ),
      loggingVariant: pulumi.decodeInput(
        map['loggingVariant'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      maxRunDuration: pulumi.decodeInput(
        map['maxRunDuration'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      minCpuPlatform: pulumi.decodeInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      nodeGroup: pulumi.decodeInput(map['nodeGroup'], pulumi.decodeString),
      nodeImageConfigs: pulumi.decodeInput(
        map['nodeImageConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigNodeImageConfig.fromMap,
        ),
      ),
      oauthScopes: pulumi.decodeInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preemptible: pulumi.decodeInput(map['preemptible'], pulumi.decodeBool),
      reservationAffinities: pulumi.decodeInput(
        map['reservationAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigReservationAffinity.fromMap,
        ),
      ),
      resourceLabels: pulumi.decodeInput(
        map['resourceLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceManagerTags: pulumi.decodeInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sandboxConfigs: pulumi.decodeInput(
        map['sandboxConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigSandboxConfig.fromMap,
        ),
      ),
      secondaryBootDisks: pulumi.decodeInput(
        map['secondaryBootDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigSecondaryBootDisk.fromMap,
        ),
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      shieldedInstanceConfigs: pulumi.decodeInput(
        map['shieldedInstanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigShieldedInstanceConfig.fromMap,
        ),
      ),
      soleTenantConfigs: pulumi.decodeInput(
        map['soleTenantConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigSoleTenantConfig.fromMap,
        ),
      ),
      spot: pulumi.decodeInput(map['spot'], pulumi.decodeBool),
      storagePools: pulumi.decodeInput(
        map['storagePools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      taintConfigs: pulumi.decodeInput(
        map['taintConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigTaintConfig.fromMap,
        ),
      ),
      taints: pulumi.decodeInput(
        map['taints'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterNodeConfigTaint.fromMap),
      ),
      windowsNodeConfigs: pulumi.decodeInput(
        map['windowsNodeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigWindowsNodeConfig.fromMap,
        ),
      ),
      workloadMetadataConfigs: pulumi.decodeInput(
        map['workloadMetadataConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigWorkloadMetadataConfig.fromMap,
        ),
      ),
    );
  }
}
