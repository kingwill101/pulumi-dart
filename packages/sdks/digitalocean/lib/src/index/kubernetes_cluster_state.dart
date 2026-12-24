// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_amd_gpu_device_metrics_exporter_plugin.dart';
import 'kubernetes_cluster_amd_gpu_device_plugin.dart';
import 'kubernetes_cluster_amd_gpu_dra_driver.dart';
import 'kubernetes_cluster_cluster_autoscaler_configuration.dart';
import 'kubernetes_cluster_control_plane_firewall.dart';
import 'kubernetes_cluster_coredns_autoscaler.dart';
import 'kubernetes_cluster_insights.dart';
import 'kubernetes_cluster_kube_config.dart';
import 'kubernetes_cluster_maintenance_policy.dart';
import 'kubernetes_cluster_nfs_csi_plugin.dart';
import 'kubernetes_cluster_node_pool.dart';
import 'kubernetes_cluster_nvidia_gpu_device_plugin.dart';
import 'kubernetes_cluster_nvidia_gpu_dra_driver.dart';
import 'kubernetes_cluster_p2p_oci_registry_plugin.dart';
import 'kubernetes_cluster_rdma_shared_device_plugin.dart';
import 'kubernetes_cluster_routing_agent.dart';
import 'kubernetes_cluster_sso.dart';

/// Input properties used for looking up and filtering KubernetesCluster resources.
class const KubernetesClusterState({
  /// Block containing options for the AMD GPU device metrics exporter component. If not specified, the component will not be installed in the cluster.
  final pulumi.Input<KubernetesClusterAmdGpuDeviceMetricsExporterPlugin?>?
  amdGpuDeviceMetricsExporterPlugin,

  /// Block containing options for the AMD GPU device plugin component. If not specified, the component will be enabled by default for clusters with AMD GPU nodes. Mutually exclusive with `amdGpuDraDriver`.
  final pulumi.Input<KubernetesClusterAmdGpuDevicePlugin?>? amdGpuDevicePlugin,

  /// Block containing options for the AMD GPU DRA driver component. Mutually exclusive with `amdGpuDevicePlugin`.
  final pulumi.Input<KubernetesClusterAmdGpuDraDriver?>? amdGpuDraDriver,

  /// A boolean value indicating whether the cluster will be automatically upgraded to new patch releases during its maintenance window.
  final pulumi.Input<bool?>? autoUpgrade,

  /// Block containing options for cluster auto-scaling. For more information.
  final pulumi.Input<List<KubernetesClusterClusterAutoscalerConfiguration>?>?
  clusterAutoscalerConfigurations,

  /// The range of IP addresses in the overlay network of the Kubernetes cluster. For more information, see [here](https://docs.digitalocean.com/products/kubernetes/how-to/create-clusters/#create-with-vpc-native).
  final pulumi.Input<String?>? clusterSubnet,

  /// The uniform resource name (URN) for the Kubernetes cluster.
  final pulumi.Input<String?>? clusterUrn,

  /// A block representing the cluster's control plane firewall
  final pulumi.Input<KubernetesClusterControlPlaneFirewall?>?
  controlPlaneFirewall,

  /// Block containing options for the CoreDNS Autoscaler component, which scales CoreDNS replicas in proportion to the cluster's size. Default: true (for 1.36.0 and later)
  final pulumi.Input<KubernetesClusterCorednsAutoscaler?>? corednsAutoscaler,

  /// The date and time when the node was created.
  final pulumi.Input<String?>? createdAt,

  /// **Use with caution.** When set to true, all associated DigitalOcean resources created via the Kubernetes API (load balancers, volumes, and volume snapshots) will be destroyed along with the cluster when it is destroyed.
  final pulumi.Input<bool?>? destroyAllAssociatedResources,

  /// The base URL of the API server on the Kubernetes master node.
  final pulumi.Input<String?>? endpoint,

  /// Enable/disable launching GPU nodes in the cluster with images without GPU drivers, allowing GPU operators to manage drivers. Mutually exclusive with other GPU-related cluster options, such as `nvidiaGpuDraDriver` and `amdGpuDraDriver`. Default: false
  final pulumi.Input<bool?>? gpuOperatorReady,

  /// Enable/disable the high availability control plane for a cluster. Once enabled for a cluster, high availability cannot be disabled. Default: true (for 1.36.0 and later)
  final pulumi.Input<bool?>? ha,

  /// Block containing the Insights telemetry the cluster opts in to. This can only be set when the cluster is created and is not returned by the API, so changes made after creation (or after importing the cluster) are ignored.
  final pulumi.Input<KubernetesClusterInsights?>? insights,

  /// The public IPv4 address of the Kubernetes master node. This will not be set if high availability is configured on the cluster (v1.21+)
  final pulumi.Input<String?>? ipv4Address,

  /// Enable/disable isolated worker nodes for the cluster. When enabled, each worker node runs on dedicated hardware. This can only be set at creation time. The cluster's VPC must have a NAT gateway attached. Default: false
  final pulumi.Input<bool?>? isolatedWorkers,

  /// A representation of the Kubernetes cluster's kubeconfig with the following attributes. Stored in the Terraform state unless `skipKubeConfig` is `true`, and empty when `sso.required` is `true`:
  final pulumi.Input<List<KubernetesClusterKubeConfig>?>? kubeConfigs,

  /// The duration in seconds that the returned Kubernetes credentials will be valid. If not set or 0, the credentials will have a 7 day expiry.
  final pulumi.Input<int?>? kubeconfigExpireSeconds,

  /// A block representing the cluster's maintenance window. Updates will be applied within this window. If not specified, a default maintenance window will be chosen. `autoUpgrade` must be set to `true` for this to have an effect.
  final pulumi.Input<KubernetesClusterMaintenancePolicy?>? maintenancePolicy,

  /// The maximum number of pods per worker node. Supported values are `110`, `220` and `450`. This can only be set at creation time; changing it forces a new cluster to be created. Default: 110
  final pulumi.Input<int?>? maxPodsPerNode,

  /// A name for the Kubernetes cluster.
  final pulumi.Input<String?>? name,

  /// Block containing options for the NFS CSI driver plugin component. If not specified, the NFS CSI plugin will not be installed in the cluster.
  final pulumi.Input<KubernetesClusterNfsCsiPlugin?>? nfsCsiPlugin,

  /// A block representing the cluster's default node pool. Additional node pools may be added to the cluster using the `digitalocean.KubernetesNodePool` resource. The following arguments may be specified:
  final pulumi.Input<KubernetesClusterNodePool?>? nodePool,

  /// Block containing options for the NVIDIA GPU device plugin component. If not specified, the component will be enabled by default for clusters with NVIDIA GPU nodes. Mutually exclusive with `nvidiaGpuDraDriver`.
  final pulumi.Input<KubernetesClusterNvidiaGpuDevicePlugin?>?
  nvidiaGpuDevicePlugin,

  /// Block containing options for the NVIDIA GPU DRA driver component. Mutually exclusive with `nvidiaGpuDevicePlugin`.
  final pulumi.Input<KubernetesClusterNvidiaGpuDraDriver?>? nvidiaGpuDraDriver,

  /// Block containing options for the Peer-to-peer OCI registry plugin component. If not specified, the p2p-oci-registry-plugin component will not be installed in the cluster.
  final pulumi.Input<KubernetesClusterP2pOciRegistryPlugin?>?
  p2pOciRegistryPlugin,

  /// Block containing options for the RDMA Shared Device Plugin (k8s-rdma-shared-dev-plugin) component. If not specified, the component will be enabled by default for clusters with GPU nodes connected to a dedicated high-speed networking fabric.
  final pulumi.Input<KubernetesClusterRdmaSharedDevicePlugin?>?
  rdmaSharedDevicePlugin,

  /// The slug identifier for the region where the Kubernetes cluster will be created.
  final pulumi.Input<dynamic>? region,

  /// Enables or disables the DigitalOcean container registry integration for the cluster. This requires that a container registry has first been created for the account. Default: false
  final pulumi.Input<bool?>? registryIntegration,

  /// Block containing options for the routing-agent component. If not specified, the routing-agent component will not be installed in the cluster.
  final pulumi.Input<KubernetesClusterRoutingAgent?>? routingAgent,

  /// The range of assignable IP addresses for services running in the Kubernetes cluster. For more information, see [here](https://docs.digitalocean.com/products/kubernetes/how-to/create-clusters/#create-with-vpc-native).
  final pulumi.Input<String?>? serviceSubnet,

  /// When `true`, `kubeConfig` is not fetched or stored in state. Turning it on does not remove credentials from earlier state snapshots. Default: `false`
  final pulumi.Input<bool?>? skipKubeConfig,

  /// Block containing Single Sign-On (SSO) configuration for the cluster using OpenID Connect (OIDC).
  final pulumi.Input<List<KubernetesClusterSso>?>? ssos,

  /// A string indicating the current status of the individual node.
  final pulumi.Input<String?>? status,

  /// Enable/disable surge upgrades for a cluster. Default: true
  final pulumi.Input<bool?>? surgeUpgrade,

  /// A list of tag names to be applied to the Kubernetes cluster.
  final pulumi.Input<List<String>?>? tags,

  /// The date and time when the node was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// The slug identifier for the version of Kubernetes used for the cluster. Use [doctl](https://github.com/digitalocean/doctl) to find the available versions `doctl kubernetes options versions`. (**Note:** A cluster may only be upgraded to newer versions in-place. If the version is decreased, a new resource will be created.)
  final pulumi.Input<String?>? version,

  /// The ID of the VPC where the Kubernetes cluster will be located.
  final pulumi.Input<String?>? vpcUuid,

  /// The ID of the VPC subnet for placing worker nodes. Must be a valid subnet in the cluster VPC. Requires that `vpcUuid` is also set.
  final pulumi.Input<String?>? workerSubnetUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amdGpuDeviceMetricsExporterPlugin':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterAmdGpuDeviceMetricsExporterPlugin,
            Map<String, dynamic>
          >(amdGpuDeviceMetricsExporterPlugin, (value) => value.toMap()),
      'amdGpuDevicePlugin':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterAmdGpuDevicePlugin,
            Map<String, dynamic>
          >(amdGpuDevicePlugin, (value) => value.toMap()),
      'amdGpuDraDriver':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterAmdGpuDraDriver,
            Map<String, dynamic>
          >(amdGpuDraDriver, (value) => value.toMap()),
      'autoUpgrade': ?autoUpgrade,
      'clusterAutoscalerConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesClusterClusterAutoscalerConfiguration>,
            List<Map<String, dynamic>>
          >(
            clusterAutoscalerConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesClusterClusterAutoscalerConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clusterSubnet': ?clusterSubnet,
      'clusterUrn': ?clusterUrn,
      'controlPlaneFirewall':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterControlPlaneFirewall,
            Map<String, dynamic>
          >(controlPlaneFirewall, (value) => value.toMap()),
      'corednsAutoscaler':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterCorednsAutoscaler,
            Map<String, dynamic>
          >(corednsAutoscaler, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'destroyAllAssociatedResources': ?destroyAllAssociatedResources,
      'endpoint': ?endpoint,
      'gpuOperatorReady': ?gpuOperatorReady,
      'ha': ?ha,
      'insights':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterInsights,
            Map<String, dynamic>
          >(insights, (value) => value.toMap()),
      'ipv4Address': ?ipv4Address,
      'isolatedWorkers': ?isolatedWorkers,
      'kubeConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesClusterKubeConfig>,
            List<Map<String, dynamic>>
          >(
            kubeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesClusterKubeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kubeconfigExpireSeconds': ?kubeconfigExpireSeconds,
      'maintenancePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterMaintenancePolicy,
            Map<String, dynamic>
          >(maintenancePolicy, (value) => value.toMap()),
      'maxPodsPerNode': ?maxPodsPerNode,
      'name': ?name,
      'nfsCsiPlugin':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterNfsCsiPlugin,
            Map<String, dynamic>
          >(nfsCsiPlugin, (value) => value.toMap()),
      'nodePool':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterNodePool,
            Map<String, dynamic>
          >(nodePool, (value) => value.toMap()),
      'nvidiaGpuDevicePlugin':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterNvidiaGpuDevicePlugin,
            Map<String, dynamic>
          >(nvidiaGpuDevicePlugin, (value) => value.toMap()),
      'nvidiaGpuDraDriver':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterNvidiaGpuDraDriver,
            Map<String, dynamic>
          >(nvidiaGpuDraDriver, (value) => value.toMap()),
      'p2pOciRegistryPlugin':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterP2pOciRegistryPlugin,
            Map<String, dynamic>
          >(p2pOciRegistryPlugin, (value) => value.toMap()),
      'rdmaSharedDevicePlugin':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterRdmaSharedDevicePlugin,
            Map<String, dynamic>
          >(rdmaSharedDevicePlugin, (value) => value.toMap()),
      'region': ?region,
      'registryIntegration': ?registryIntegration,
      'routingAgent':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterRoutingAgent,
            Map<String, dynamic>
          >(routingAgent, (value) => value.toMap()),
      'serviceSubnet': ?serviceSubnet,
      'skipKubeConfig': ?skipKubeConfig,
      'ssos':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesClusterSso>,
            List<Map<String, dynamic>>
          >(
            ssos,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesClusterSso,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
      'surgeUpgrade': ?surgeUpgrade,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
      'version': ?version,
      'vpcUuid': ?vpcUuid,
      'workerSubnetUuid': ?workerSubnetUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amdGpuDeviceMetricsExporterPlugin: pulumi.decodeOptionalObjectInput(
        map['amdGpuDeviceMetricsExporterPlugin'],
        KubernetesClusterAmdGpuDeviceMetricsExporterPlugin.fromMap,
      ),
      amdGpuDevicePlugin: pulumi.decodeOptionalObjectInput(
        map['amdGpuDevicePlugin'],
        KubernetesClusterAmdGpuDevicePlugin.fromMap,
      ),
      amdGpuDraDriver: pulumi.decodeOptionalObjectInput(
        map['amdGpuDraDriver'],
        KubernetesClusterAmdGpuDraDriver.fromMap,
      ),
      autoUpgrade: pulumi.decodeOptionalInput(
        map['autoUpgrade'],
        pulumi.decodeBool,
      ),
      clusterAutoscalerConfigurations: pulumi.decodeOptionalInput(
        map['clusterAutoscalerConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesClusterClusterAutoscalerConfiguration.fromMap,
        ),
      ),
      clusterSubnet: pulumi.decodeOptionalInput(
        map['clusterSubnet'],
        pulumi.decodeString,
      ),
      clusterUrn: pulumi.decodeOptionalInput(
        map['clusterUrn'],
        pulumi.decodeString,
      ),
      controlPlaneFirewall: pulumi.decodeOptionalObjectInput(
        map['controlPlaneFirewall'],
        KubernetesClusterControlPlaneFirewall.fromMap,
      ),
      corednsAutoscaler: pulumi.decodeOptionalObjectInput(
        map['corednsAutoscaler'],
        KubernetesClusterCorednsAutoscaler.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      destroyAllAssociatedResources: pulumi.decodeOptionalInput(
        map['destroyAllAssociatedResources'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      gpuOperatorReady: pulumi.decodeOptionalInput(
        map['gpuOperatorReady'],
        pulumi.decodeBool,
      ),
      ha: pulumi.decodeOptionalInput(map['ha'], pulumi.decodeBool),
      insights: pulumi.decodeOptionalObjectInput(
        map['insights'],
        KubernetesClusterInsights.fromMap,
      ),
      ipv4Address: pulumi.decodeOptionalInput(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      isolatedWorkers: pulumi.decodeOptionalInput(
        map['isolatedWorkers'],
        pulumi.decodeBool,
      ),
      kubeConfigs: pulumi.decodeOptionalInput(
        map['kubeConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, KubernetesClusterKubeConfig.fromMap),
      ),
      kubeconfigExpireSeconds: pulumi.decodeOptionalInput(
        map['kubeconfigExpireSeconds'],
        pulumi.decodeInt,
      ),
      maintenancePolicy: pulumi.decodeOptionalObjectInput(
        map['maintenancePolicy'],
        KubernetesClusterMaintenancePolicy.fromMap,
      ),
      maxPodsPerNode: pulumi.decodeOptionalInput(
        map['maxPodsPerNode'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nfsCsiPlugin: pulumi.decodeOptionalObjectInput(
        map['nfsCsiPlugin'],
        KubernetesClusterNfsCsiPlugin.fromMap,
      ),
      nodePool: pulumi.decodeOptionalObjectInput(
        map['nodePool'],
        KubernetesClusterNodePool.fromMap,
      ),
      nvidiaGpuDevicePlugin: pulumi.decodeOptionalObjectInput(
        map['nvidiaGpuDevicePlugin'],
        KubernetesClusterNvidiaGpuDevicePlugin.fromMap,
      ),
      nvidiaGpuDraDriver: pulumi.decodeOptionalObjectInput(
        map['nvidiaGpuDraDriver'],
        KubernetesClusterNvidiaGpuDraDriver.fromMap,
      ),
      p2pOciRegistryPlugin: pulumi.decodeOptionalObjectInput(
        map['p2pOciRegistryPlugin'],
        KubernetesClusterP2pOciRegistryPlugin.fromMap,
      ),
      rdmaSharedDevicePlugin: pulumi.decodeOptionalObjectInput(
        map['rdmaSharedDevicePlugin'],
        KubernetesClusterRdmaSharedDevicePlugin.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], (value) => value),
      registryIntegration: pulumi.decodeOptionalInput(
        map['registryIntegration'],
        pulumi.decodeBool,
      ),
      routingAgent: pulumi.decodeOptionalObjectInput(
        map['routingAgent'],
        KubernetesClusterRoutingAgent.fromMap,
      ),
      serviceSubnet: pulumi.decodeOptionalInput(
        map['serviceSubnet'],
        pulumi.decodeString,
      ),
      skipKubeConfig: pulumi.decodeOptionalInput(
        map['skipKubeConfig'],
        pulumi.decodeBool,
      ),
      ssos: pulumi.decodeOptionalInput(
        map['ssos'],
        (value) => pulumi.decodeObjectList(value, KubernetesClusterSso.fromMap),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      surgeUpgrade: pulumi.decodeOptionalInput(
        map['surgeUpgrade'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      vpcUuid: pulumi.decodeOptionalInput(map['vpcUuid'], pulumi.decodeString),
      workerSubnetUuid: pulumi.decodeOptionalInput(
        map['workerSubnetUuid'],
        pulumi.decodeString,
      ),
    );
  }
}
