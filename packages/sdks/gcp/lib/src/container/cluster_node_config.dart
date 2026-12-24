// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_config_advanced_machine_features.dart';
import 'cluster_node_config_boot_disk.dart';
import 'cluster_node_config_confidential_nodes.dart';
import 'cluster_node_config_containerd_config.dart';
import 'cluster_node_config_effective_taint.dart';
import 'cluster_node_config_ephemeral_storage_config.dart';
import 'cluster_node_config_ephemeral_storage_local_ssd_config.dart';
import 'cluster_node_config_fast_socket.dart';
import 'cluster_node_config_gcfs_config.dart';
import 'cluster_node_config_guest_accelerator.dart';
import 'cluster_node_config_gvnic.dart';
import 'cluster_node_config_host_maintenance_policy.dart';
import 'cluster_node_config_kubelet_config.dart';
import 'cluster_node_config_linux_node_config.dart';
import 'cluster_node_config_local_nvme_ssd_block_config.dart';
import 'cluster_node_config_node_image_config.dart';
import 'cluster_node_config_reservation_affinity.dart';
import 'cluster_node_config_sandbox_config.dart';
import 'cluster_node_config_secondary_boot_disk.dart';
import 'cluster_node_config_shielded_instance_config.dart';
import 'cluster_node_config_sole_tenant_config.dart';
import 'cluster_node_config_taint.dart';
import 'cluster_node_config_taint_config.dart';
import 'cluster_node_config_windows_node_config.dart';
import 'cluster_node_config_workload_metadata_config.dart';

class const ClusterNodeConfig({
  /// Specifies options for controlling
  /// advanced machine features. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigAdvancedMachineFeatures?>?
  advancedMachineFeatures,

  /// Configuration of the node pool boot disk. Structure is documented below
  final pulumi.Input<ClusterNodeConfigBootDisk?>? bootDisk,

  /// The Customer Managed Encryption Key used to encrypt the boot disk attached to each node in the node pool. This should be of the form projects/[KEY_PROJECT_ID]/locations/[LOCATION]/keyRings/[RING_NAME]/cryptoKeys/[KEY_NAME]. For more information about protecting resources with Cloud KMS Keys please see: https://cloud.google.com/compute/docs/disks/customer-managed-encryption
  final pulumi.Input<String?>? bootDiskKmsKey,

  /// Configuration for Confidential Nodes feature. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigConfidentialNodes?>? confidentialNodes,

  /// Parameters to customize containerd runtime. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigContainerdConfig?>? containerdConfig,

  /// Size of the disk attached to each node, specified
  /// in GB. The smallest allowed disk size is 10GB. Defaults to 100GB. This is being migrated to `boot_disk.size_gb`, and must match if specified in both places.
  /// Prefer configuring `bootDisk`.
  final pulumi.Input<int?>? diskSizeGb,

  /// Type of the disk attached to each node
  /// (e.g. 'pd-standard', 'pd-balanced', 'pd-ssd', or 'hyperdisk-balanced'). Defaults to `hyperdisk-balanced` if `hyperdisk-balanced` is supported and `pd-balanced` is not supported for the machine type; otherwise defaults to `pd-balanced`. This is being migrated to `boot_disk.disk_type`, and must match if specified in both places. Prefer configuring `bootDisk`.
  final pulumi.Input<String?>? diskType,

  /// List of kubernetes taints applied to each node. Structure is documented above.
  final pulumi.Input<List<ClusterNodeConfigEffectiveTaint>?>? effectiveTaints,

  /// Enabling Confidential Storage will create boot disk with confidential mode. It is disabled by default.
  final pulumi.Input<bool?>? enableConfidentialStorage,

  /// ) Parameters for the ephemeral storage filesystem. If unspecified, ephemeral storage is backed by the boot disk. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigEphemeralStorageConfig?>?
  ephemeralStorageConfig,

  /// Parameters for the ephemeral storage filesystem. If unspecified, ephemeral storage is backed by the boot disk. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigEphemeralStorageLocalSsdConfig?>?
  ephemeralStorageLocalSsdConfig,

  /// Parameters for the NCCL Fast Socket feature. If unspecified, NCCL Fast Socket will not be enabled on the node pool.
  /// Node Pool must enable gvnic.
  /// GKE version 1.25.2-gke.1700 or later.
  /// Structure is documented below.
  final pulumi.Input<ClusterNodeConfigFastSocket?>? fastSocket,

  /// Enables Flex Start provisioning model for the node pool.
  final pulumi.Input<bool?>? flexStart,

  /// Parameters for the Google Container Filesystem (GCFS).
  /// If unspecified, GCFS will not be enabled on the node pool. When enabling this feature you must specify `imageType = "COS_CONTAINERD"` and `nodeVersion` from GKE versions 1.19 or later to use it.
  /// For GKE versions 1.19, 1.20, and 1.21, the recommended minimum `nodeVersion` would be 1.19.15-gke.1300, 1.20.11-gke.1300, and 1.21.5-gke.1300 respectively.
  /// A `machineType` that has more than 16 GiB of memory is also recommended.
  /// GCFS must be enabled in order to use [image streaming](https://cloud.google.com/kubernetes-engine/docs/how-to/image-streaming).
  /// Structure is documented below.
  final pulumi.Input<ClusterNodeConfigGcfsConfig?>? gcfsConfig,

  /// The type of GPUDirect strategy to enable on the node. See the [GKE network docs](https://docs.cloud.google.com/kubernetes-engine/docs/how-to/gpu-bandwidth-gpudirect-tcpx) for information on available modes.
  final pulumi.Input<String?>? gpudirectStrategy,

  /// List of the type and count of accelerator cards attached to the instance.
  /// Structure documented below.
  final pulumi.Input<List<ClusterNodeConfigGuestAccelerator>?>?
  guestAccelerators,

  /// Google Virtual NIC (gVNIC) is a virtual network interface.
  /// Installing the gVNIC driver allows for more efficient traffic transmission across the Google network infrastructure.
  /// gVNIC is an alternative to the virtIO-based ethernet driver. GKE nodes must use a Container-Optimized OS node image.
  /// GKE node version 1.15.11-gke.15 or later
  /// Structure is documented below.
  final pulumi.Input<ClusterNodeConfigGvnic?>? gvnic,

  /// ) The maintenance policy for the hosts on which the GKE VMs run on. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigHostMaintenancePolicy?>?
  hostMaintenancePolicy,

  /// The image type to use for this node. Note that changing the image type
  /// will delete and recreate all nodes in the node pool.
  final pulumi.Input<String?>? imageType,

  /// Node kubelet configs. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigKubeletConfig?>? kubeletConfig,

  /// The Kubernetes labels (key/value pairs) to be applied to each node. The kubernetes.io/ and k8s.io/ prefixes are
  /// reserved by Kubernetes Core components and cannot be specified.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Parameters that can be configured on Linux nodes. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigLinuxNodeConfig?>? linuxNodeConfig,

  /// Parameters for the local NVMe SSDs. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigLocalNvmeSsdBlockConfig?>?
  localNvmeSsdBlockConfig,

  /// The amount of local SSD disks that will be
  /// attached to each cluster node. Defaults to 0.
  final pulumi.Input<int?>? localSsdCount,

  /// Possible Local SSD encryption modes:
  /// Accepted values are:
  /// * `STANDARD_ENCRYPTION`: The given node will be encrypted using keys managed by Google infrastructure and the keys wll be deleted when the node is deleted.
  /// * `EPHEMERAL_KEY_ENCRYPTION`: The given node will opt-in for using ephemeral key for encrypting Local SSDs. The Local SSDs will not be able to recover data in case of node crash.
  final pulumi.Input<String?>? localSsdEncryptionMode,

  /// Parameter for specifying the type of logging agent used in a node pool. This will override any cluster-wide default value. Valid values include DEFAULT and MAX_THROUGHPUT. See [Increasing logging agent throughput](https://cloud.google.com/stackdriver/docs/solutions/gke/managing-logs#throughput) for more information.
  final pulumi.Input<String?>? loggingVariant,

  /// The name of a Google Compute Engine machine type.
  /// Defaults to `e2-medium`. To create a custom machine type, value should be set as specified
  /// [here](https://cloud.google.com/compute/docs/reference/latest/instances#machineType).
  final pulumi.Input<String?>? machineType,

  /// The runtime of each node in the node pool in seconds, terminated by 's'. Example: "3600s".
  final pulumi.Input<String?>? maxRunDuration,

  /// The metadata key/value pairs assigned to instances in
  /// the cluster. From GKE `1.12` onwards, `disable-legacy-endpoints` is set to
  /// `true` by the API; if `metadata` is set but that default value is not
  /// included, the provider will attempt to unset the value. To avoid this, set the
  /// value in your config.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Minimum CPU platform to be used by this instance.
  /// The instance may be scheduled on the specified or newer CPU platform. Applicable
  /// values are the friendly names of CPU platforms, such as `Intel Haswell`. See the
  /// [official documentation](https://cloud.google.com/compute/docs/instances/specify-min-cpu-platform)
  /// for more information.
  final pulumi.Input<String?>? minCpuPlatform,

  /// Setting this field will assign instances of this pool to run on the specified node group. This is useful for running workloads on [sole tenant nodes](https://cloud.google.com/compute/docs/nodes/sole-tenant-nodes).
  final pulumi.Input<String?>? nodeGroup,

  /// The node image configuration to use for this node pool. Structure is documented below.
  final pulumi.Input<List<ClusterNodeConfigNodeImageConfig>?>? nodeImageConfigs,

  /// The set of Google API scopes to be made available
  /// on all of the node VMs under the "default" service account.
  /// Use the "https://www.googleapis.com/auth/cloud-platform" scope to grant access to all APIs. It is recommended that you set `serviceAccount` to a non-default service account and grant IAM roles to that service account for only the resources that it needs.
  ///
  /// See the [official documentation](https://cloud.google.com/kubernetes-engine/docs/how-to/access-scopes) for information on migrating off of legacy access scopes.
  final pulumi.Input<List<String>?>? oauthScopes,

  /// A boolean that represents whether or not the underlying node VMs
  /// are preemptible. See the [official documentation](https://cloud.google.com/container-engine/docs/preemptible-vm)
  /// for more information. Defaults to false.
  final pulumi.Input<bool?>? preemptible,

  /// The configuration of the desired reservation which instances could take capacity from. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigReservationAffinity?>?
  reservationAffinity,

  /// The GCP labels (key/value pairs) to be applied to each node. Refer [here](https://cloud.google.com/kubernetes-engine/docs/how-to/creating-managing-labels)
  /// for how these labels are applied to clusters, node pools and nodes.
  final pulumi.Input<Map<String, String>?>? resourceLabels,

  /// A map of resource manager tag keys and values to be attached to the nodes for managing Compute Engine firewalls using Network Firewall Policies. Tags must be according to specifications found [here](https://cloud.google.com/vpc/docs/tags-firewalls-overview#specifications). A maximum of 5 tag key-value pairs can be specified. Existing tags will be replaced with new values. Tags must be in one of the following formats ([KEY]=[VALUE]) 1. `tagKeys/{tag_key_id}=tagValues/{tag_value_id}` 2. `{org_id}/{tag_key_name}={tag_value_name}` 3. `{project_id}/{tag_key_name}={tag_value_name}`.
  final pulumi.Input<Map<String, String>?>? resourceManagerTags,

  /// [GKE Sandbox](https://cloud.google.com/kubernetes-engine/docs/how-to/sandbox-pods) configuration. When enabling this feature you must specify `imageType = "COS_CONTAINERD"` and `nodeVersion = "1.12.7-gke.17"` or later to use it.
  /// Structure is documented below.
  final pulumi.Input<ClusterNodeConfigSandboxConfig?>? sandboxConfig,

  /// Parameters for secondary boot disks to preload container images and data on new nodes. Structure is documented below. `gcfsConfig` must be `enabled=true` for this feature to work. `minMasterVersion` must also be set to use GKE 1.28.3-gke.106700 or later versions.
  final pulumi.Input<List<ClusterNodeConfigSecondaryBootDisk>?>?
  secondaryBootDisks,

  /// The service account to be used by the Node VMs.
  /// If not specified, the "default" service account is used.
  final pulumi.Input<String?>? serviceAccount,

  /// Shielded Instance options. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigShieldedInstanceConfig?>?
  shieldedInstanceConfig,

  /// Allows specifying multiple [node affinities](https://cloud.google.com/compute/docs/nodes/sole-tenant-nodes#node_affinity_and_anti-affinity) useful for running workloads on [sole tenant nodes](https://cloud.google.com/kubernetes-engine/docs/how-to/sole-tenancy). Structure is documented below.
  final pulumi.Input<ClusterNodeConfigSoleTenantConfig?>? soleTenantConfig,

  /// A boolean that represents whether the underlying node VMs are spot.
  /// See the [official documentation](https://cloud.google.com/kubernetes-engine/docs/concepts/spot-vms)
  /// for more information. Defaults to false.
  final pulumi.Input<bool?>? spot,

  /// The list of Storage Pools where boot disks are provisioned.
  final pulumi.Input<List<String>?>? storagePools,

  /// The list of instance tags applied to all nodes. Tags are used to identify
  /// valid sources or targets for network firewalls.
  final pulumi.Input<List<String>?>? tags,

  /// Taint configuration for the node pool. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigTaintConfig?>? taintConfig,

  /// A list of
  /// [Kubernetes taints](https://kubernetes.io/docs/concepts/configuration/taint-and-toleration/)
  /// to apply to nodes. This field will only report drift on taint keys that are
  /// already managed with Pulumi, use `effectiveTaints` to view the list of
  /// GKE-managed taints on the node pool from all sources. Importing this resource
  /// will not record any taints as being Pulumi-managed, and will cause drift with
  /// any configured taints. Structure is documented below.
  final pulumi.Input<List<ClusterNodeConfigTaint>?>? taints,

  /// Windows node configuration. Structure is documented below.
  final pulumi.Input<ClusterNodeConfigWindowsNodeConfig?>? windowsNodeConfig,

  /// Metadata configuration to expose to workloads on the node pool.
  /// Structure is documented below.
  final pulumi.Input<ClusterNodeConfigWorkloadMetadataConfig?>?
  workloadMetadataConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedMachineFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigAdvancedMachineFeatures,
            Map<String, dynamic>
          >(advancedMachineFeatures, (value) => value.toMap()),
      'bootDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigBootDisk,
            Map<String, dynamic>
          >(bootDisk, (value) => value.toMap()),
      'bootDiskKmsKey': ?bootDiskKmsKey,
      'confidentialNodes':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigConfidentialNodes,
            Map<String, dynamic>
          >(confidentialNodes, (value) => value.toMap()),
      'containerdConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigContainerdConfig,
            Map<String, dynamic>
          >(containerdConfig, (value) => value.toMap()),
      'diskSizeGb': ?diskSizeGb,
      'diskType': ?diskType,
      'effectiveTaints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterNodeConfigEffectiveTaint>,
            List<Map<String, dynamic>>
          >(
            effectiveTaints,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodeConfigEffectiveTaint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableConfidentialStorage': ?enableConfidentialStorage,
      'ephemeralStorageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigEphemeralStorageConfig,
            Map<String, dynamic>
          >(ephemeralStorageConfig, (value) => value.toMap()),
      'ephemeralStorageLocalSsdConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigEphemeralStorageLocalSsdConfig,
            Map<String, dynamic>
          >(ephemeralStorageLocalSsdConfig, (value) => value.toMap()),
      'fastSocket':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigFastSocket,
            Map<String, dynamic>
          >(fastSocket, (value) => value.toMap()),
      'flexStart': ?flexStart,
      'gcfsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigGcfsConfig,
            Map<String, dynamic>
          >(gcfsConfig, (value) => value.toMap()),
      'gpudirectStrategy': ?gpudirectStrategy,
      'guestAccelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterNodeConfigGuestAccelerator>,
            List<Map<String, dynamic>>
          >(
            guestAccelerators,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodeConfigGuestAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gvnic':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigGvnic,
            Map<String, dynamic>
          >(gvnic, (value) => value.toMap()),
      'hostMaintenancePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigHostMaintenancePolicy,
            Map<String, dynamic>
          >(hostMaintenancePolicy, (value) => value.toMap()),
      'imageType': ?imageType,
      'kubeletConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigKubeletConfig,
            Map<String, dynamic>
          >(kubeletConfig, (value) => value.toMap()),
      'labels': ?labels,
      'linuxNodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigLinuxNodeConfig,
            Map<String, dynamic>
          >(linuxNodeConfig, (value) => value.toMap()),
      'localNvmeSsdBlockConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigLocalNvmeSsdBlockConfig,
            Map<String, dynamic>
          >(localNvmeSsdBlockConfig, (value) => value.toMap()),
      'localSsdCount': ?localSsdCount,
      'localSsdEncryptionMode': ?localSsdEncryptionMode,
      'loggingVariant': ?loggingVariant,
      'machineType': ?machineType,
      'maxRunDuration': ?maxRunDuration,
      'metadata': ?metadata,
      'minCpuPlatform': ?minCpuPlatform,
      'nodeGroup': ?nodeGroup,
      'nodeImageConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterNodeConfigNodeImageConfig>,
            List<Map<String, dynamic>>
          >(
            nodeImageConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodeConfigNodeImageConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'oauthScopes': ?oauthScopes,
      'preemptible': ?preemptible,
      'reservationAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigReservationAffinity,
            Map<String, dynamic>
          >(reservationAffinity, (value) => value.toMap()),
      'resourceLabels': ?resourceLabels,
      'resourceManagerTags': ?resourceManagerTags,
      'sandboxConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigSandboxConfig,
            Map<String, dynamic>
          >(sandboxConfig, (value) => value.toMap()),
      'secondaryBootDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterNodeConfigSecondaryBootDisk>,
            List<Map<String, dynamic>>
          >(
            secondaryBootDisks,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodeConfigSecondaryBootDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccount': ?serviceAccount,
      'shieldedInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigShieldedInstanceConfig,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'soleTenantConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigSoleTenantConfig,
            Map<String, dynamic>
          >(soleTenantConfig, (value) => value.toMap()),
      'spot': ?spot,
      'storagePools': ?storagePools,
      'tags': ?tags,
      'taintConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigTaintConfig,
            Map<String, dynamic>
          >(taintConfig, (value) => value.toMap()),
      'taints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterNodeConfigTaint>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodeConfigTaint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'windowsNodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigWindowsNodeConfig,
            Map<String, dynamic>
          >(windowsNodeConfig, (value) => value.toMap()),
      'workloadMetadataConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigWorkloadMetadataConfig,
            Map<String, dynamic>
          >(workloadMetadataConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedMachineFeatures: pulumi.decodeOptionalObjectInput(
        map['advancedMachineFeatures'],
        ClusterNodeConfigAdvancedMachineFeatures.fromMap,
      ),
      bootDisk: pulumi.decodeOptionalObjectInput(
        map['bootDisk'],
        ClusterNodeConfigBootDisk.fromMap,
      ),
      bootDiskKmsKey: pulumi.decodeOptionalInput(
        map['bootDiskKmsKey'],
        pulumi.decodeString,
      ),
      confidentialNodes: pulumi.decodeOptionalObjectInput(
        map['confidentialNodes'],
        ClusterNodeConfigConfidentialNodes.fromMap,
      ),
      containerdConfig: pulumi.decodeOptionalObjectInput(
        map['containerdConfig'],
        ClusterNodeConfigContainerdConfig.fromMap,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
      effectiveTaints: pulumi.decodeOptionalInput(
        map['effectiveTaints'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNodeConfigEffectiveTaint.fromMap,
        ),
      ),
      enableConfidentialStorage: pulumi.decodeOptionalInput(
        map['enableConfidentialStorage'],
        pulumi.decodeBool,
      ),
      ephemeralStorageConfig: pulumi.decodeOptionalObjectInput(
        map['ephemeralStorageConfig'],
        ClusterNodeConfigEphemeralStorageConfig.fromMap,
      ),
      ephemeralStorageLocalSsdConfig: pulumi.decodeOptionalObjectInput(
        map['ephemeralStorageLocalSsdConfig'],
        ClusterNodeConfigEphemeralStorageLocalSsdConfig.fromMap,
      ),
      fastSocket: pulumi.decodeOptionalObjectInput(
        map['fastSocket'],
        ClusterNodeConfigFastSocket.fromMap,
      ),
      flexStart: pulumi.decodeOptionalInput(
        map['flexStart'],
        pulumi.decodeBool,
      ),
      gcfsConfig: pulumi.decodeOptionalObjectInput(
        map['gcfsConfig'],
        ClusterNodeConfigGcfsConfig.fromMap,
      ),
      gpudirectStrategy: pulumi.decodeOptionalInput(
        map['gpudirectStrategy'],
        pulumi.decodeString,
      ),
      guestAccelerators: pulumi.decodeOptionalInput(
        map['guestAccelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNodeConfigGuestAccelerator.fromMap,
        ),
      ),
      gvnic: pulumi.decodeOptionalObjectInput(
        map['gvnic'],
        ClusterNodeConfigGvnic.fromMap,
      ),
      hostMaintenancePolicy: pulumi.decodeOptionalObjectInput(
        map['hostMaintenancePolicy'],
        ClusterNodeConfigHostMaintenancePolicy.fromMap,
      ),
      imageType: pulumi.decodeOptionalInput(
        map['imageType'],
        pulumi.decodeString,
      ),
      kubeletConfig: pulumi.decodeOptionalObjectInput(
        map['kubeletConfig'],
        ClusterNodeConfigKubeletConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      linuxNodeConfig: pulumi.decodeOptionalObjectInput(
        map['linuxNodeConfig'],
        ClusterNodeConfigLinuxNodeConfig.fromMap,
      ),
      localNvmeSsdBlockConfig: pulumi.decodeOptionalObjectInput(
        map['localNvmeSsdBlockConfig'],
        ClusterNodeConfigLocalNvmeSsdBlockConfig.fromMap,
      ),
      localSsdCount: pulumi.decodeOptionalInput(
        map['localSsdCount'],
        pulumi.decodeInt,
      ),
      localSsdEncryptionMode: pulumi.decodeOptionalInput(
        map['localSsdEncryptionMode'],
        pulumi.decodeString,
      ),
      loggingVariant: pulumi.decodeOptionalInput(
        map['loggingVariant'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      maxRunDuration: pulumi.decodeOptionalInput(
        map['maxRunDuration'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      minCpuPlatform: pulumi.decodeOptionalInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      nodeGroup: pulumi.decodeOptionalInput(
        map['nodeGroup'],
        pulumi.decodeString,
      ),
      nodeImageConfigs: pulumi.decodeOptionalInput(
        map['nodeImageConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNodeConfigNodeImageConfig.fromMap,
        ),
      ),
      oauthScopes: pulumi.decodeOptionalInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preemptible: pulumi.decodeOptionalInput(
        map['preemptible'],
        pulumi.decodeBool,
      ),
      reservationAffinity: pulumi.decodeOptionalObjectInput(
        map['reservationAffinity'],
        ClusterNodeConfigReservationAffinity.fromMap,
      ),
      resourceLabels: pulumi.decodeOptionalInput(
        map['resourceLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceManagerTags: pulumi.decodeOptionalInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sandboxConfig: pulumi.decodeOptionalObjectInput(
        map['sandboxConfig'],
        ClusterNodeConfigSandboxConfig.fromMap,
      ),
      secondaryBootDisks: pulumi.decodeOptionalInput(
        map['secondaryBootDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNodeConfigSecondaryBootDisk.fromMap,
        ),
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      shieldedInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['shieldedInstanceConfig'],
        ClusterNodeConfigShieldedInstanceConfig.fromMap,
      ),
      soleTenantConfig: pulumi.decodeOptionalObjectInput(
        map['soleTenantConfig'],
        ClusterNodeConfigSoleTenantConfig.fromMap,
      ),
      spot: pulumi.decodeOptionalInput(map['spot'], pulumi.decodeBool),
      storagePools: pulumi.decodeOptionalInput(
        map['storagePools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      taintConfig: pulumi.decodeOptionalObjectInput(
        map['taintConfig'],
        ClusterNodeConfigTaintConfig.fromMap,
      ),
      taints: pulumi.decodeOptionalInput(
        map['taints'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterNodeConfigTaint.fromMap),
      ),
      windowsNodeConfig: pulumi.decodeOptionalObjectInput(
        map['windowsNodeConfig'],
        ClusterNodeConfigWindowsNodeConfig.fromMap,
      ),
      workloadMetadataConfig: pulumi.decodeOptionalObjectInput(
        map['workloadMetadataConfig'],
        ClusterNodeConfigWorkloadMetadataConfig.fromMap,
      ),
    );
  }
}
