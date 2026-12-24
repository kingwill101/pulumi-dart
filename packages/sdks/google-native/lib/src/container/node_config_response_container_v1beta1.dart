// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_response_container_v1beta1.dart';
import 'advanced_machine_features_response_container_v1beta1.dart';
import 'confidential_nodes_response_container_v1beta1.dart';
import 'ephemeral_storage_config_response.dart';
import 'ephemeral_storage_local_ssd_config_response_container_v1beta1.dart';
import 'fast_socket_response_container_v1beta1.dart';
import 'gcfs_config_response_container_v1beta1.dart';
import 'host_maintenance_policy_response.dart';
import 'linux_node_config_response_container_v1beta1.dart';
import 'local_nvme_ssd_block_config_response_container_v1beta1.dart';
import 'node_kubelet_config_response_container_v1beta1.dart';
import 'node_pool_logging_config_response_container_v1beta1.dart';
import 'node_taint_response_container_v1beta1.dart';
import 'reservation_affinity_response_container_v1beta1.dart';
import 'resource_manager_tags_response_container_v1beta1.dart';
import 'sandbox_config_response_container_v1beta1.dart';
import 'shielded_instance_config_response_container_v1beta1.dart';
import 'sole_tenant_config_response_container_v1beta1.dart';
import 'virtual_nicresponse_container_v1beta1.dart';
import 'windows_node_config_response_container_v1beta1.dart';
import 'workload_metadata_config_response_container_v1beta1.dart';

/// Parameters that describe the nodes in a cluster. GKE Autopilot clusters do not recognize parameters in `NodeConfig`. Use AutoprovisioningNodePoolDefaults instead.
class const NodeConfigResponseContainerV1beta1({
  /// A list of hardware accelerators to be attached to each node. See https://cloud.google.com/compute/docs/gpus for more information about support for GPUs.
  required final pulumi.Input<List<AcceleratorConfigResponseContainerV1beta1>>
  accelerators,

  /// Advanced features for the Compute Engine VM.
  required final pulumi.Input<AdvancedMachineFeaturesResponseContainerV1beta1>
  advancedMachineFeatures,

  /// The Customer Managed Encryption Key used to encrypt the boot disk attached to each node in the node pool. This should be of the form projects/[KEY_PROJECT_ID]/locations/[LOCATION]/keyRings/[RING_NAME]/cryptoKeys/[KEY_NAME]. For more information about protecting resources with Cloud KMS Keys please see: https://cloud.google.com/compute/docs/disks/customer-managed-encryption
  required final pulumi.Input<String> bootDiskKmsKey,

  /// Confidential nodes config. All the nodes in the node pool will be Confidential VM once enabled.
  required final pulumi.Input<ConfidentialNodesResponseContainerV1beta1>
  confidentialNodes,

  /// Size of the disk attached to each node, specified in GB. The smallest allowed disk size is 10GB. If unspecified, the default disk size is 100GB.
  required final pulumi.Input<int> diskSizeGb,

  /// Type of the disk attached to each node (e.g. 'pd-standard', 'pd-ssd' or 'pd-balanced') If unspecified, the default disk type is 'pd-standard'
  required final pulumi.Input<String> diskType,

  /// Optional. Enable confidential storage on Hyperdisk. boot_disk_kms_key is required when enable_confidential_storage is true. This is only available for private preview.
  required final pulumi.Input<bool> enableConfidentialStorage,

  /// Parameters for the ephemeral storage filesystem. If unspecified, ephemeral storage is backed by the boot disk.
  required final pulumi.Input<EphemeralStorageConfigResponse>
  ephemeralStorageConfig,

  /// Parameters for the node ephemeral storage using Local SSDs. If unspecified, ephemeral storage is backed by the boot disk. This field is functionally equivalent to the ephemeral_storage_config
  required final pulumi.Input<
    EphemeralStorageLocalSsdConfigResponseContainerV1beta1
  >
  ephemeralStorageLocalSsdConfig,

  /// Enable or disable NCCL fast socket for the node pool.
  required final pulumi.Input<FastSocketResponseContainerV1beta1> fastSocket,

  /// GCFS (Google Container File System) configs.
  required final pulumi.Input<GcfsConfigResponseContainerV1beta1> gcfsConfig,

  /// Enable or disable gvnic on the node pool.
  required final pulumi.Input<VirtualNICResponseContainerV1beta1> gvnic,

  /// HostMaintenancePolicy contains the desired maintenance policy for the Google Compute Engine hosts.
  required final pulumi.Input<HostMaintenancePolicyResponse>
  hostMaintenancePolicy,

  /// The image type to use for this node. Note that for a given image type, the latest version of it will be used. Please see https://cloud.google.com/kubernetes-engine/docs/concepts/node-images for available image types.
  required final pulumi.Input<String> imageType,

  /// Node kubelet configs.
  required final pulumi.Input<NodeKubeletConfigResponseContainerV1beta1>
  kubeletConfig,

  /// The map of Kubernetes labels (key/value pairs) to be applied to each node. These will added in addition to any default label(s) that Kubernetes may apply to the node. In case of conflict in label keys, the applied set may differ depending on the Kubernetes version -- it's best to assume the behavior is undefined and conflicts should be avoided. For more information, including usage and the valid values, see: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/
  required final pulumi.Input<Map<String, String>> labels,

  /// Parameters that can be configured on Linux nodes.
  required final pulumi.Input<LinuxNodeConfigResponseContainerV1beta1>
  linuxNodeConfig,

  /// Parameters for using raw-block Local NVMe SSDs.
  required final pulumi.Input<LocalNvmeSsdBlockConfigResponseContainerV1beta1>
  localNvmeSsdBlockConfig,

  /// The number of local SSD disks to be attached to the node. The limit for this value is dependent upon the maximum number of disks available on a machine per zone. See: https://cloud.google.com/compute/docs/disks/local-ssd for more information.
  required final pulumi.Input<int> localSsdCount,

  /// Logging configuration.
  required final pulumi.Input<NodePoolLoggingConfigResponseContainerV1beta1>
  loggingConfig,

  /// The name of a Google Compute Engine [machine type](https://cloud.google.com/compute/docs/machine-types). If unspecified, the default machine type is `e2-medium`.
  required final pulumi.Input<String> machineType,

  /// The metadata key/value pairs assigned to instances in the cluster. Keys must conform to the regexp `[a-zA-Z0-9-_]+` and be less than 128 bytes in length. These are reflected as part of a URL in the metadata server. Additionally, to avoid ambiguity, keys must not conflict with any other metadata keys for the project or be one of the reserved keys: - "cluster-location" - "cluster-name" - "cluster-uid" - "configure-sh" - "containerd-configure-sh" - "enable-oslogin" - "gci-ensure-gke-docker" - "gci-metrics-enabled" - "gci-update-strategy" - "instance-template" - "kube-env" - "startup-script" - "user-data" - "disable-address-manager" - "windows-startup-script-ps1" - "common-psm1" - "k8s-node-setup-psm1" - "install-ssh-psm1" - "user-profile-psm1" Values are free-form strings, and only have meaning as interpreted by the image running in the instance. The only restriction placed on them is that each value's size must be less than or equal to 32 KB. The total size of all keys and values must be less than 512 KB.
  required final pulumi.Input<Map<String, String>> metadata,

  /// Minimum CPU platform to be used by this instance. The instance may be scheduled on the specified or newer CPU platform. Applicable values are the friendly names of CPU platforms, such as `minCpuPlatform: "Intel Haswell"` or `minCpuPlatform: "Intel Sandy Bridge"`. For more information, read [how to specify min CPU platform](https://cloud.google.com/compute/docs/instances/specify-min-cpu-platform).
  required final pulumi.Input<String> minCpuPlatform,

  /// Setting this field will assign instances of this pool to run on the specified node group. This is useful for running workloads on [sole tenant nodes](https://cloud.google.com/compute/docs/nodes/sole-tenant-nodes).
  required final pulumi.Input<String> nodeGroup,

  /// The set of Google API scopes to be made available on all of the node VMs under the "default" service account. The following scopes are recommended, but not required, and by default are not included: * `https://www.googleapis.com/auth/compute` is required for mounting persistent storage on your nodes. * `https://www.googleapis.com/auth/devstorage.read_only` is required for communicating with **gcr.io** (the [Google Container Registry](https://cloud.google.com/container-registry/)). If unspecified, no scopes are added, unless Cloud Logging or Cloud Monitoring are enabled, in which case their required scopes will be added.
  required final pulumi.Input<List<String>> oauthScopes,

  /// Whether the nodes are created as preemptible VM instances. See: https://cloud.google.com/compute/docs/instances/preemptible for more information about preemptible VM instances.
  required final pulumi.Input<bool> preemptible,

  /// The optional reservation affinity. Setting this field will apply the specified [Zonal Compute Reservation](https://cloud.google.com/compute/docs/instances/reserving-zonal-resources) to this node pool.
  required final pulumi.Input<ReservationAffinityResponseContainerV1beta1>
  reservationAffinity,

  /// The resource labels for the node pool to use to annotate any related Google Compute Engine resources.
  required final pulumi.Input<Map<String, String>> resourceLabels,

  /// A map of resource manager tag keys and values to be attached to the nodes.
  required final pulumi.Input<ResourceManagerTagsResponseContainerV1beta1>
  resourceManagerTags,

  /// Sandbox configuration for this node.
  required final pulumi.Input<SandboxConfigResponseContainerV1beta1>
  sandboxConfig,

  /// The Google Cloud Platform Service Account to be used by the node VMs. Specify the email address of the Service Account; otherwise, if no Service Account is specified, the "default" service account is used.
  required final pulumi.Input<String> serviceAccount,

  /// Shielded Instance options.
  required final pulumi.Input<ShieldedInstanceConfigResponseContainerV1beta1>
  shieldedInstanceConfig,

  /// Parameters for node pools to be backed by shared sole tenant node groups.
  required final pulumi.Input<SoleTenantConfigResponseContainerV1beta1>
  soleTenantConfig,

  /// Spot flag for enabling Spot VM, which is a rebrand of the existing preemptible flag.
  required final pulumi.Input<bool> spot,

  /// The list of instance tags applied to all nodes. Tags are used to identify valid sources or targets for network firewalls and are specified by the client during cluster or node pool creation. Each tag within the list must comply with RFC1035.
  required final pulumi.Input<List<String>> tags,

  /// List of kubernetes taints to be applied to each node. For more information, including usage and the valid values, see: https://kubernetes.io/docs/concepts/configuration/taint-and-toleration/
  required final pulumi.Input<List<NodeTaintResponseContainerV1beta1>> taints,

  /// Parameters that can be configured on Windows nodes.
  required final pulumi.Input<WindowsNodeConfigResponseContainerV1beta1>
  windowsNodeConfig,

  /// The workload metadata configuration for this node.
  required final pulumi.Input<WorkloadMetadataConfigResponseContainerV1beta1>
  workloadMetadataConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          pulumi.Input.mapInputValue<
            List<AcceleratorConfigResponseContainerV1beta1>,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  AcceleratorConfigResponseContainerV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'advancedMachineFeatures':
          pulumi.Input.mapInputValue<
            AdvancedMachineFeaturesResponseContainerV1beta1,
            Map<String, dynamic>
          >(advancedMachineFeatures, (value) => value.toMap()),
      'bootDiskKmsKey': bootDiskKmsKey,
      'confidentialNodes':
          pulumi.Input.mapInputValue<
            ConfidentialNodesResponseContainerV1beta1,
            Map<String, dynamic>
          >(confidentialNodes, (value) => value.toMap()),
      'diskSizeGb': diskSizeGb,
      'diskType': diskType,
      'enableConfidentialStorage': enableConfidentialStorage,
      'ephemeralStorageConfig':
          pulumi.Input.mapInputValue<
            EphemeralStorageConfigResponse,
            Map<String, dynamic>
          >(ephemeralStorageConfig, (value) => value.toMap()),
      'ephemeralStorageLocalSsdConfig':
          pulumi.Input.mapInputValue<
            EphemeralStorageLocalSsdConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(ephemeralStorageLocalSsdConfig, (value) => value.toMap()),
      'fastSocket':
          pulumi.Input.mapInputValue<
            FastSocketResponseContainerV1beta1,
            Map<String, dynamic>
          >(fastSocket, (value) => value.toMap()),
      'gcfsConfig':
          pulumi.Input.mapInputValue<
            GcfsConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(gcfsConfig, (value) => value.toMap()),
      'gvnic':
          pulumi.Input.mapInputValue<
            VirtualNICResponseContainerV1beta1,
            Map<String, dynamic>
          >(gvnic, (value) => value.toMap()),
      'hostMaintenancePolicy':
          pulumi.Input.mapInputValue<
            HostMaintenancePolicyResponse,
            Map<String, dynamic>
          >(hostMaintenancePolicy, (value) => value.toMap()),
      'imageType': imageType,
      'kubeletConfig':
          pulumi.Input.mapInputValue<
            NodeKubeletConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(kubeletConfig, (value) => value.toMap()),
      'labels': labels,
      'linuxNodeConfig':
          pulumi.Input.mapInputValue<
            LinuxNodeConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(linuxNodeConfig, (value) => value.toMap()),
      'localNvmeSsdBlockConfig':
          pulumi.Input.mapInputValue<
            LocalNvmeSsdBlockConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(localNvmeSsdBlockConfig, (value) => value.toMap()),
      'localSsdCount': localSsdCount,
      'loggingConfig':
          pulumi.Input.mapInputValue<
            NodePoolLoggingConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'machineType': machineType,
      'metadata': metadata,
      'minCpuPlatform': minCpuPlatform,
      'nodeGroup': nodeGroup,
      'oauthScopes': oauthScopes,
      'preemptible': preemptible,
      'reservationAffinity':
          pulumi.Input.mapInputValue<
            ReservationAffinityResponseContainerV1beta1,
            Map<String, dynamic>
          >(reservationAffinity, (value) => value.toMap()),
      'resourceLabels': resourceLabels,
      'resourceManagerTags':
          pulumi.Input.mapInputValue<
            ResourceManagerTagsResponseContainerV1beta1,
            Map<String, dynamic>
          >(resourceManagerTags, (value) => value.toMap()),
      'sandboxConfig':
          pulumi.Input.mapInputValue<
            SandboxConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(sandboxConfig, (value) => value.toMap()),
      'serviceAccount': serviceAccount,
      'shieldedInstanceConfig':
          pulumi.Input.mapInputValue<
            ShieldedInstanceConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'soleTenantConfig':
          pulumi.Input.mapInputValue<
            SoleTenantConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(soleTenantConfig, (value) => value.toMap()),
      'spot': spot,
      'tags': tags,
      'taints':
          pulumi.Input.mapInputValue<
            List<NodeTaintResponseContainerV1beta1>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<
                  NodeTaintResponseContainerV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'windowsNodeConfig':
          pulumi.Input.mapInputValue<
            WindowsNodeConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(windowsNodeConfig, (value) => value.toMap()),
      'workloadMetadataConfig':
          pulumi.Input.mapInputValue<
            WorkloadMetadataConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(workloadMetadataConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          AcceleratorConfigResponseContainerV1beta1.fromMap,
        ),
      ),
      advancedMachineFeatures: pulumi.decodeObjectInput(
        map['advancedMachineFeatures'],
        AdvancedMachineFeaturesResponseContainerV1beta1.fromMap,
      ),
      bootDiskKmsKey: pulumi.decodeInput(
        map['bootDiskKmsKey'],
        pulumi.decodeString,
      ),
      confidentialNodes: pulumi.decodeObjectInput(
        map['confidentialNodes'],
        ConfidentialNodesResponseContainerV1beta1.fromMap,
      ),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeInt),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      enableConfidentialStorage: pulumi.decodeInput(
        map['enableConfidentialStorage'],
        pulumi.decodeBool,
      ),
      ephemeralStorageConfig: pulumi.decodeObjectInput(
        map['ephemeralStorageConfig'],
        EphemeralStorageConfigResponse.fromMap,
      ),
      ephemeralStorageLocalSsdConfig: pulumi.decodeObjectInput(
        map['ephemeralStorageLocalSsdConfig'],
        EphemeralStorageLocalSsdConfigResponseContainerV1beta1.fromMap,
      ),
      fastSocket: pulumi.decodeObjectInput(
        map['fastSocket'],
        FastSocketResponseContainerV1beta1.fromMap,
      ),
      gcfsConfig: pulumi.decodeObjectInput(
        map['gcfsConfig'],
        GcfsConfigResponseContainerV1beta1.fromMap,
      ),
      gvnic: pulumi.decodeObjectInput(
        map['gvnic'],
        VirtualNICResponseContainerV1beta1.fromMap,
      ),
      hostMaintenancePolicy: pulumi.decodeObjectInput(
        map['hostMaintenancePolicy'],
        HostMaintenancePolicyResponse.fromMap,
      ),
      imageType: pulumi.decodeInput(map['imageType'], pulumi.decodeString),
      kubeletConfig: pulumi.decodeObjectInput(
        map['kubeletConfig'],
        NodeKubeletConfigResponseContainerV1beta1.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      linuxNodeConfig: pulumi.decodeObjectInput(
        map['linuxNodeConfig'],
        LinuxNodeConfigResponseContainerV1beta1.fromMap,
      ),
      localNvmeSsdBlockConfig: pulumi.decodeObjectInput(
        map['localNvmeSsdBlockConfig'],
        LocalNvmeSsdBlockConfigResponseContainerV1beta1.fromMap,
      ),
      localSsdCount: pulumi.decodeInput(map['localSsdCount'], pulumi.decodeInt),
      loggingConfig: pulumi.decodeObjectInput(
        map['loggingConfig'],
        NodePoolLoggingConfigResponseContainerV1beta1.fromMap,
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      minCpuPlatform: pulumi.decodeInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      nodeGroup: pulumi.decodeInput(map['nodeGroup'], pulumi.decodeString),
      oauthScopes: pulumi.decodeInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preemptible: pulumi.decodeInput(map['preemptible'], pulumi.decodeBool),
      reservationAffinity: pulumi.decodeObjectInput(
        map['reservationAffinity'],
        ReservationAffinityResponseContainerV1beta1.fromMap,
      ),
      resourceLabels: pulumi.decodeInput(
        map['resourceLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceManagerTags: pulumi.decodeObjectInput(
        map['resourceManagerTags'],
        ResourceManagerTagsResponseContainerV1beta1.fromMap,
      ),
      sandboxConfig: pulumi.decodeObjectInput(
        map['sandboxConfig'],
        SandboxConfigResponseContainerV1beta1.fromMap,
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      shieldedInstanceConfig: pulumi.decodeObjectInput(
        map['shieldedInstanceConfig'],
        ShieldedInstanceConfigResponseContainerV1beta1.fromMap,
      ),
      soleTenantConfig: pulumi.decodeObjectInput(
        map['soleTenantConfig'],
        SoleTenantConfigResponseContainerV1beta1.fromMap,
      ),
      spot: pulumi.decodeInput(map['spot'], pulumi.decodeBool),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      taints: pulumi.decodeInput(
        map['taints'],
        (value) => pulumi.decodeObjectList(
          value,
          NodeTaintResponseContainerV1beta1.fromMap,
        ),
      ),
      windowsNodeConfig: pulumi.decodeObjectInput(
        map['windowsNodeConfig'],
        WindowsNodeConfigResponseContainerV1beta1.fromMap,
      ),
      workloadMetadataConfig: pulumi.decodeObjectInput(
        map['workloadMetadataConfig'],
        WorkloadMetadataConfigResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
