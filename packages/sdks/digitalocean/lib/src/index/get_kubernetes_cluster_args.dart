// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_kubernetes_cluster_amd_gpu_device_metrics_exporter_plugin.dart';
import 'get_kubernetes_cluster_amd_gpu_device_plugin.dart';
import 'get_kubernetes_cluster_amd_gpu_dra_driver.dart';
import 'get_kubernetes_cluster_cluster_autoscaler_configuration.dart';
import 'get_kubernetes_cluster_coredns_autoscaler.dart';
import 'get_kubernetes_cluster_nfs_csi_plugin.dart';
import 'get_kubernetes_cluster_nvidia_gpu_device_plugin.dart';
import 'get_kubernetes_cluster_nvidia_gpu_dra_driver.dart';
import 'get_kubernetes_cluster_p2p_oci_registry_plugin.dart';
import 'get_kubernetes_cluster_rdma_shared_device_plugin.dart';
import 'get_kubernetes_cluster_routing_agent.dart';
import 'get_kubernetes_cluster_sso.dart';

/// {@template pulumi_index_get_kubernetes_cluster_get_kubernetes_cluster_args_doc}
/// Arguments for getKubernetesCluster.
/// {@endtemplate}
/// {@macro pulumi_index_get_kubernetes_cluster_get_kubernetes_cluster_args_doc}
class const GetKubernetesClusterArgs({
  final pulumi.Input<GetKubernetesClusterAmdGpuDeviceMetricsExporterPlugin?>?
  amdGpuDeviceMetricsExporterPlugin,
  final pulumi.Input<GetKubernetesClusterAmdGpuDevicePlugin?>?
  amdGpuDevicePlugin,
  final pulumi.Input<GetKubernetesClusterAmdGpuDraDriver?>? amdGpuDraDriver,
  final pulumi.Input<List<GetKubernetesClusterClusterAutoscalerConfiguration>?>?
  clusterAutoscalerConfigurations,
  final pulumi.Input<GetKubernetesClusterCorednsAutoscaler?>? corednsAutoscaler,
  final pulumi.Input<int?>? kubeconfigExpireSeconds,

  /// The name of Kubernetes cluster.
  required final pulumi.Input<String> name,
  final pulumi.Input<GetKubernetesClusterNfsCsiPlugin?>? nfsCsiPlugin,
  final pulumi.Input<GetKubernetesClusterNvidiaGpuDevicePlugin?>?
  nvidiaGpuDevicePlugin,
  final pulumi.Input<GetKubernetesClusterNvidiaGpuDraDriver?>?
  nvidiaGpuDraDriver,
  final pulumi.Input<GetKubernetesClusterP2pOciRegistryPlugin?>?
  p2pOciRegistryPlugin,
  final pulumi.Input<GetKubernetesClusterRdmaSharedDevicePlugin?>?
  rdmaSharedDevicePlugin,
  final pulumi.Input<GetKubernetesClusterRoutingAgent?>? routingAgent,
  final pulumi.Input<List<GetKubernetesClusterSso>?>? ssos,

  /// A list of tag names applied to the node pool.
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amdGpuDeviceMetricsExporterPlugin':
          ?pulumi.Input.mapOptionalInputValue<
            GetKubernetesClusterAmdGpuDeviceMetricsExporterPlugin,
            Map<String, dynamic>
          >(amdGpuDeviceMetricsExporterPlugin, (value) => value.toMap()),
      'amdGpuDevicePlugin':
          ?pulumi.Input.mapOptionalInputValue<
            GetKubernetesClusterAmdGpuDevicePlugin,
            Map<String, dynamic>
          >(amdGpuDevicePlugin, (value) => value.toMap()),
      'amdGpuDraDriver':
          ?pulumi.Input.mapOptionalInputValue<
            GetKubernetesClusterAmdGpuDraDriver,
            Map<String, dynamic>
          >(amdGpuDraDriver, (value) => value.toMap()),
      'clusterAutoscalerConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetKubernetesClusterClusterAutoscalerConfiguration>,
            List<Map<String, dynamic>>
          >(
            clusterAutoscalerConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetKubernetesClusterClusterAutoscalerConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'corednsAutoscaler':
          ?pulumi.Input.mapOptionalInputValue<
            GetKubernetesClusterCorednsAutoscaler,
            Map<String, dynamic>
          >(corednsAutoscaler, (value) => value.toMap()),
      'kubeconfigExpireSeconds': ?kubeconfigExpireSeconds,
      'name': name,
      'nfsCsiPlugin':
          ?pulumi.Input.mapOptionalInputValue<
            GetKubernetesClusterNfsCsiPlugin,
            Map<String, dynamic>
          >(nfsCsiPlugin, (value) => value.toMap()),
      'nvidiaGpuDevicePlugin':
          ?pulumi.Input.mapOptionalInputValue<
            GetKubernetesClusterNvidiaGpuDevicePlugin,
            Map<String, dynamic>
          >(nvidiaGpuDevicePlugin, (value) => value.toMap()),
      'nvidiaGpuDraDriver':
          ?pulumi.Input.mapOptionalInputValue<
            GetKubernetesClusterNvidiaGpuDraDriver,
            Map<String, dynamic>
          >(nvidiaGpuDraDriver, (value) => value.toMap()),
      'p2pOciRegistryPlugin':
          ?pulumi.Input.mapOptionalInputValue<
            GetKubernetesClusterP2pOciRegistryPlugin,
            Map<String, dynamic>
          >(p2pOciRegistryPlugin, (value) => value.toMap()),
      'rdmaSharedDevicePlugin':
          ?pulumi.Input.mapOptionalInputValue<
            GetKubernetesClusterRdmaSharedDevicePlugin,
            Map<String, dynamic>
          >(rdmaSharedDevicePlugin, (value) => value.toMap()),
      'routingAgent':
          ?pulumi.Input.mapOptionalInputValue<
            GetKubernetesClusterRoutingAgent,
            Map<String, dynamic>
          >(routingAgent, (value) => value.toMap()),
      'ssos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetKubernetesClusterSso>,
            List<Map<String, dynamic>>
          >(
            ssos,
            (value) =>
                pulumi.Input.encodeList<
                  GetKubernetesClusterSso,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amdGpuDeviceMetricsExporterPlugin: pulumi.decodeOptionalObjectInput(
        map['amdGpuDeviceMetricsExporterPlugin'],
        GetKubernetesClusterAmdGpuDeviceMetricsExporterPlugin.fromMap,
      ),
      amdGpuDevicePlugin: pulumi.decodeOptionalObjectInput(
        map['amdGpuDevicePlugin'],
        GetKubernetesClusterAmdGpuDevicePlugin.fromMap,
      ),
      amdGpuDraDriver: pulumi.decodeOptionalObjectInput(
        map['amdGpuDraDriver'],
        GetKubernetesClusterAmdGpuDraDriver.fromMap,
      ),
      clusterAutoscalerConfigurations: pulumi.decodeOptionalInput(
        map['clusterAutoscalerConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterClusterAutoscalerConfiguration.fromMap,
        ),
      ),
      corednsAutoscaler: pulumi.decodeOptionalObjectInput(
        map['corednsAutoscaler'],
        GetKubernetesClusterCorednsAutoscaler.fromMap,
      ),
      kubeconfigExpireSeconds: pulumi.decodeOptionalInput(
        map['kubeconfigExpireSeconds'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nfsCsiPlugin: pulumi.decodeOptionalObjectInput(
        map['nfsCsiPlugin'],
        GetKubernetesClusterNfsCsiPlugin.fromMap,
      ),
      nvidiaGpuDevicePlugin: pulumi.decodeOptionalObjectInput(
        map['nvidiaGpuDevicePlugin'],
        GetKubernetesClusterNvidiaGpuDevicePlugin.fromMap,
      ),
      nvidiaGpuDraDriver: pulumi.decodeOptionalObjectInput(
        map['nvidiaGpuDraDriver'],
        GetKubernetesClusterNvidiaGpuDraDriver.fromMap,
      ),
      p2pOciRegistryPlugin: pulumi.decodeOptionalObjectInput(
        map['p2pOciRegistryPlugin'],
        GetKubernetesClusterP2pOciRegistryPlugin.fromMap,
      ),
      rdmaSharedDevicePlugin: pulumi.decodeOptionalObjectInput(
        map['rdmaSharedDevicePlugin'],
        GetKubernetesClusterRdmaSharedDevicePlugin.fromMap,
      ),
      routingAgent: pulumi.decodeOptionalObjectInput(
        map['routingAgent'],
        GetKubernetesClusterRoutingAgent.fromMap,
      ),
      ssos: pulumi.decodeOptionalInput(
        map['ssos'],
        (value) =>
            pulumi.decodeObjectList(value, GetKubernetesClusterSso.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
