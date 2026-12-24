// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_kubernetes_cluster_amd_gpu_device_metrics_exporter_plugin.dart';
import 'get_kubernetes_cluster_amd_gpu_device_plugin.dart';
import 'get_kubernetes_cluster_amd_gpu_dra_driver.dart';
import 'get_kubernetes_cluster_cluster_autoscaler_configuration.dart';
import 'get_kubernetes_cluster_control_plane_firewall.dart';
import 'get_kubernetes_cluster_coredns_autoscaler.dart';
import 'get_kubernetes_cluster_kube_config.dart';
import 'get_kubernetes_cluster_maintenance_policy.dart';
import 'get_kubernetes_cluster_nfs_csi_plugin.dart';
import 'get_kubernetes_cluster_node_pool.dart';
import 'get_kubernetes_cluster_nvidia_gpu_device_plugin.dart';
import 'get_kubernetes_cluster_nvidia_gpu_dra_driver.dart';
import 'get_kubernetes_cluster_p2p_oci_registry_plugin.dart';
import 'get_kubernetes_cluster_rdma_shared_device_plugin.dart';
import 'get_kubernetes_cluster_routing_agent.dart';
import 'get_kubernetes_cluster_sso.dart';

/// Result data returned by getKubernetesCluster.
class const GetKubernetesClusterResult({
  final GetKubernetesClusterAmdGpuDeviceMetricsExporterPlugin?
  amdGpuDeviceMetricsExporterPlugin,
  final GetKubernetesClusterAmdGpuDevicePlugin? amdGpuDevicePlugin,
  final GetKubernetesClusterAmdGpuDraDriver? amdGpuDraDriver,

  /// A boolean value indicating whether the cluster will be automatically upgraded to new patch releases during its maintenance window.
  final bool? autoUpgrade,
  final List<GetKubernetesClusterClusterAutoscalerConfiguration>?
  clusterAutoscalerConfigurations,

  /// The range of IP addresses in the overlay network of the Kubernetes cluster.
  final String? clusterSubnet,
  final List<GetKubernetesClusterControlPlaneFirewall>? controlPlaneFirewalls,
  final GetKubernetesClusterCorednsAutoscaler? corednsAutoscaler,

  /// The date and time when the node was created.
  final String? createdAt,

  /// The base URL of the API server on the Kubernetes master node.
  final String? endpoint,

  /// A boolean value indicating whether GPU nodes in the cluster are launched with images without GPU drivers, allowing GPU operators to manage drivers.
  final bool? gpuOperatorReady,
  final bool? ha,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The public IPv4 address of the Kubernetes master node.
  final String? ipv4Address,

  /// A boolean value indicating whether the cluster has isolated worker nodes enabled.
  final bool? isolatedWorkers,

  /// A representation of the Kubernetes cluster's kubeconfig with the following attributes. Empty when `sso.required` is `true`. These values are stored in the Terraform state. To read credentials without storing them, use the [`digitaloceanKubernetesClusterCredentials`](https://www.terraform.io/providers/digitalocean/digitalocean/latest/docs/ephemeral-resources/kubernetes_cluster_credentials) ephemeral resource instead of this data source:
  final List<GetKubernetesClusterKubeConfig>? kubeConfigs,
  final int? kubeconfigExpireSeconds,

  /// The maintenance policy of the Kubernetes cluster. Digital Ocean has a default maintenancen window.
  final List<GetKubernetesClusterMaintenancePolicy>? maintenancePolicies,

  /// The maximum number of pods per worker node.
  final int? maxPodsPerNode,

  /// The auto-generated name for the node.
  final String? name,
  final GetKubernetesClusterNfsCsiPlugin? nfsCsiPlugin,

  /// A list of node pools associated with the cluster. Each node pool exports the following attributes:
  final List<GetKubernetesClusterNodePool>? nodePools,
  final GetKubernetesClusterNvidiaGpuDevicePlugin? nvidiaGpuDevicePlugin,
  final GetKubernetesClusterNvidiaGpuDraDriver? nvidiaGpuDraDriver,
  final GetKubernetesClusterP2pOciRegistryPlugin? p2pOciRegistryPlugin,
  final GetKubernetesClusterRdmaSharedDevicePlugin? rdmaSharedDevicePlugin,

  /// The slug identifier for the region where the Kubernetes cluster is located.
  final String? region,
  final GetKubernetesClusterRoutingAgent? routingAgent,

  /// The range of assignable IP addresses for services running in the Kubernetes cluster.
  final String? serviceSubnet,
  final List<GetKubernetesClusterSso>? ssos,

  /// A string indicating the current status of the individual node.
  final String? status,
  final bool? surgeUpgrade,

  /// A list of tag names applied to the node pool.
  final List<String>? tags,

  /// The date and time when the node was last updated.
  final String? updatedAt,

  /// The uniform resource name (URN) for the Kubernetes cluster.
  final String? urn,

  /// The slug identifier for the version of Kubernetes used for the cluster.
  final String? version,

  /// The ID of the VPC where the Kubernetes cluster is located.
  final String? vpcUuid,
  final String? workerSubnetUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amdGpuDeviceMetricsExporterPlugin': ?amdGpuDeviceMetricsExporterPlugin
          ?.toMap(),
      'amdGpuDevicePlugin': ?amdGpuDevicePlugin?.toMap(),
      'amdGpuDraDriver': ?amdGpuDraDriver?.toMap(),
      'autoUpgrade': ?autoUpgrade,
      'clusterAutoscalerConfigurations':
          ?switch (clusterAutoscalerConfigurations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetKubernetesClusterClusterAutoscalerConfiguration,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'clusterSubnet': ?clusterSubnet,
      'controlPlaneFirewalls': ?switch (controlPlaneFirewalls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterControlPlaneFirewall,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'corednsAutoscaler': ?corednsAutoscaler?.toMap(),
      'createdAt': ?createdAt,
      'endpoint': ?endpoint,
      'gpuOperatorReady': ?gpuOperatorReady,
      'ha': ?ha,
      'id': ?id,
      'ipv4Address': ?ipv4Address,
      'isolatedWorkers': ?isolatedWorkers,
      'kubeConfigs': ?switch (kubeConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterKubeConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kubeconfigExpireSeconds': ?kubeconfigExpireSeconds,
      'maintenancePolicies': ?switch (maintenancePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterMaintenancePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maxPodsPerNode': ?maxPodsPerNode,
      'name': ?name,
      'nfsCsiPlugin': ?nfsCsiPlugin?.toMap(),
      'nodePools': ?switch (nodePools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterNodePool,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nvidiaGpuDevicePlugin': ?nvidiaGpuDevicePlugin?.toMap(),
      'nvidiaGpuDraDriver': ?nvidiaGpuDraDriver?.toMap(),
      'p2pOciRegistryPlugin': ?p2pOciRegistryPlugin?.toMap(),
      'rdmaSharedDevicePlugin': ?rdmaSharedDevicePlugin?.toMap(),
      'region': ?region,
      'routingAgent': ?routingAgent?.toMap(),
      'serviceSubnet': ?serviceSubnet,
      'ssos': ?switch (ssos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterSso,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'surgeUpgrade': ?surgeUpgrade,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
      'urn': ?urn,
      'version': ?version,
      'vpcUuid': ?vpcUuid,
      'workerSubnetUuid': ?workerSubnetUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amdGpuDeviceMetricsExporterPlugin: pulumi.decodeNullableObject(
        map['amdGpuDeviceMetricsExporterPlugin'],
        GetKubernetesClusterAmdGpuDeviceMetricsExporterPlugin.fromMap,
      ),
      amdGpuDevicePlugin: pulumi.decodeNullableObject(
        map['amdGpuDevicePlugin'],
        GetKubernetesClusterAmdGpuDevicePlugin.fromMap,
      ),
      amdGpuDraDriver: pulumi.decodeNullableObject(
        map['amdGpuDraDriver'],
        GetKubernetesClusterAmdGpuDraDriver.fromMap,
      ),
      autoUpgrade: pulumi.decodeOptional(map['autoUpgrade'], pulumi.decodeBool),
      clusterAutoscalerConfigurations: pulumi.decodeOptional(
        map['clusterAutoscalerConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterClusterAutoscalerConfiguration.fromMap,
        ),
      ),
      clusterSubnet: pulumi.decodeOptional(
        map['clusterSubnet'],
        pulumi.decodeString,
      ),
      controlPlaneFirewalls: pulumi.decodeOptional(
        map['controlPlaneFirewalls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterControlPlaneFirewall.fromMap,
        ),
      ),
      corednsAutoscaler: pulumi.decodeNullableObject(
        map['corednsAutoscaler'],
        GetKubernetesClusterCorednsAutoscaler.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      gpuOperatorReady: pulumi.decodeOptional(
        map['gpuOperatorReady'],
        pulumi.decodeBool,
      ),
      ha: pulumi.decodeOptional(map['ha'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv4Address: pulumi.decodeOptional(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      isolatedWorkers: pulumi.decodeOptional(
        map['isolatedWorkers'],
        pulumi.decodeBool,
      ),
      kubeConfigs: pulumi.decodeOptional(
        map['kubeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterKubeConfig.fromMap,
        ),
      ),
      kubeconfigExpireSeconds: pulumi.decodeOptional(
        map['kubeconfigExpireSeconds'],
        pulumi.decodeInt,
      ),
      maintenancePolicies: pulumi.decodeOptional(
        map['maintenancePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterMaintenancePolicy.fromMap,
        ),
      ),
      maxPodsPerNode: pulumi.decodeOptional(
        map['maxPodsPerNode'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nfsCsiPlugin: pulumi.decodeNullableObject(
        map['nfsCsiPlugin'],
        GetKubernetesClusterNfsCsiPlugin.fromMap,
      ),
      nodePools: pulumi.decodeOptional(
        map['nodePools'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterNodePool.fromMap,
        ),
      ),
      nvidiaGpuDevicePlugin: pulumi.decodeNullableObject(
        map['nvidiaGpuDevicePlugin'],
        GetKubernetesClusterNvidiaGpuDevicePlugin.fromMap,
      ),
      nvidiaGpuDraDriver: pulumi.decodeNullableObject(
        map['nvidiaGpuDraDriver'],
        GetKubernetesClusterNvidiaGpuDraDriver.fromMap,
      ),
      p2pOciRegistryPlugin: pulumi.decodeNullableObject(
        map['p2pOciRegistryPlugin'],
        GetKubernetesClusterP2pOciRegistryPlugin.fromMap,
      ),
      rdmaSharedDevicePlugin: pulumi.decodeNullableObject(
        map['rdmaSharedDevicePlugin'],
        GetKubernetesClusterRdmaSharedDevicePlugin.fromMap,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routingAgent: pulumi.decodeNullableObject(
        map['routingAgent'],
        GetKubernetesClusterRoutingAgent.fromMap,
      ),
      serviceSubnet: pulumi.decodeOptional(
        map['serviceSubnet'],
        pulumi.decodeString,
      ),
      ssos: pulumi.decodeOptional(
        map['ssos'],
        (value) =>
            pulumi.decodeObjectList(value, GetKubernetesClusterSso.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      surgeUpgrade: pulumi.decodeOptional(
        map['surgeUpgrade'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      vpcUuid: pulumi.decodeOptional(map['vpcUuid'], pulumi.decodeString),
      workerSubnetUuid: pulumi.decodeOptional(
        map['workerSubnetUuid'],
        pulumi.decodeString,
      ),
    );
  }
}
