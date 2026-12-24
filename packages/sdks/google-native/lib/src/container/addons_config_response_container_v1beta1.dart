// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_run_config_response_container_v1beta1.dart';
import 'config_connector_config_response_container_v1beta1.dart';
import 'dns_cache_config_response_container_v1beta1.dart';
import 'gce_persistent_disk_csi_driver_config_response_container_v1beta1.dart';
import 'gcp_filestore_csi_driver_config_response_container_v1beta1.dart';
import 'gcs_fuse_csi_driver_config_response_container_v1beta1.dart';
import 'gke_backup_agent_config_response_container_v1beta1.dart';
import 'horizontal_pod_autoscaling_response_container_v1beta1.dart';
import 'http_load_balancing_response_container_v1beta1.dart';
import 'istio_config_response.dart';
import 'kalm_config_response.dart';
import 'kubernetes_dashboard_response_container_v1beta1.dart';
import 'network_policy_config_response_container_v1beta1.dart';

/// Configuration for the addons that can be automatically spun up in the cluster, enabling additional functionality.
class const AddonsConfigResponseContainerV1beta1({
  /// Configuration for the Cloud Run addon. The `IstioConfig` addon must be enabled in order to enable Cloud Run addon. This option can only be enabled at cluster creation time.
  required final pulumi.Input<CloudRunConfigResponseContainerV1beta1>
  cloudRunConfig,

  /// Configuration for the ConfigConnector add-on, a Kubernetes extension to manage hosted GCP services through the Kubernetes API
  required final pulumi.Input<ConfigConnectorConfigResponseContainerV1beta1>
  configConnectorConfig,

  /// Configuration for NodeLocalDNS, a dns cache running on cluster nodes
  required final pulumi.Input<DnsCacheConfigResponseContainerV1beta1>
  dnsCacheConfig,

  /// Configuration for the Compute Engine Persistent Disk CSI driver.
  required final pulumi.Input<
    GcePersistentDiskCsiDriverConfigResponseContainerV1beta1
  >
  gcePersistentDiskCsiDriverConfig,

  /// Configuration for the GCP Filestore CSI driver.
  required final pulumi.Input<
    GcpFilestoreCsiDriverConfigResponseContainerV1beta1
  >
  gcpFilestoreCsiDriverConfig,

  /// Configuration for the Cloud Storage Fuse CSI driver.
  required final pulumi.Input<GcsFuseCsiDriverConfigResponseContainerV1beta1>
  gcsFuseCsiDriverConfig,

  /// Configuration for the Backup for GKE agent addon.
  required final pulumi.Input<GkeBackupAgentConfigResponseContainerV1beta1>
  gkeBackupAgentConfig,

  /// Configuration for the horizontal pod autoscaling feature, which increases or decreases the number of replica pods a replication controller has based on the resource usage of the existing pods.
  required final pulumi.Input<HorizontalPodAutoscalingResponseContainerV1beta1>
  horizontalPodAutoscaling,

  /// Configuration for the HTTP (L7) load balancing controller addon, which makes it easy to set up HTTP load balancers for services in a cluster.
  required final pulumi.Input<HttpLoadBalancingResponseContainerV1beta1>
  httpLoadBalancing,

  /// Configuration for Istio, an open platform to connect, manage, and secure microservices.
  required final pulumi.Input<IstioConfigResponse> istioConfig,

  /// Configuration for the KALM addon, which manages the lifecycle of k8s applications.
  required final pulumi.Input<KalmConfigResponse> kalmConfig,

  /// Configuration for the Kubernetes Dashboard. This addon is deprecated, and will be disabled in 1.15. It is recommended to use the Cloud Console to manage and monitor your Kubernetes clusters, workloads and applications. For more information, see: https://cloud.google.com/kubernetes-engine/docs/concepts/dashboards
  required final pulumi.Input<KubernetesDashboardResponseContainerV1beta1>
  kubernetesDashboard,

  /// Configuration for NetworkPolicy. This only tracks whether the addon is enabled or not on the Master, it does not track whether network policy is enabled for the nodes.
  required final pulumi.Input<NetworkPolicyConfigResponseContainerV1beta1>
  networkPolicyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRunConfig':
          pulumi.Input.mapInputValue<
            CloudRunConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(cloudRunConfig, (value) => value.toMap()),
      'configConnectorConfig':
          pulumi.Input.mapInputValue<
            ConfigConnectorConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(configConnectorConfig, (value) => value.toMap()),
      'dnsCacheConfig':
          pulumi.Input.mapInputValue<
            DnsCacheConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(dnsCacheConfig, (value) => value.toMap()),
      'gcePersistentDiskCsiDriverConfig':
          pulumi.Input.mapInputValue<
            GcePersistentDiskCsiDriverConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(gcePersistentDiskCsiDriverConfig, (value) => value.toMap()),
      'gcpFilestoreCsiDriverConfig':
          pulumi.Input.mapInputValue<
            GcpFilestoreCsiDriverConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(gcpFilestoreCsiDriverConfig, (value) => value.toMap()),
      'gcsFuseCsiDriverConfig':
          pulumi.Input.mapInputValue<
            GcsFuseCsiDriverConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(gcsFuseCsiDriverConfig, (value) => value.toMap()),
      'gkeBackupAgentConfig':
          pulumi.Input.mapInputValue<
            GkeBackupAgentConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(gkeBackupAgentConfig, (value) => value.toMap()),
      'horizontalPodAutoscaling':
          pulumi.Input.mapInputValue<
            HorizontalPodAutoscalingResponseContainerV1beta1,
            Map<String, dynamic>
          >(horizontalPodAutoscaling, (value) => value.toMap()),
      'httpLoadBalancing':
          pulumi.Input.mapInputValue<
            HttpLoadBalancingResponseContainerV1beta1,
            Map<String, dynamic>
          >(httpLoadBalancing, (value) => value.toMap()),
      'istioConfig':
          pulumi.Input.mapInputValue<IstioConfigResponse, Map<String, dynamic>>(
            istioConfig,
            (value) => value.toMap(),
          ),
      'kalmConfig':
          pulumi.Input.mapInputValue<KalmConfigResponse, Map<String, dynamic>>(
            kalmConfig,
            (value) => value.toMap(),
          ),
      'kubernetesDashboard':
          pulumi.Input.mapInputValue<
            KubernetesDashboardResponseContainerV1beta1,
            Map<String, dynamic>
          >(kubernetesDashboard, (value) => value.toMap()),
      'networkPolicyConfig':
          pulumi.Input.mapInputValue<
            NetworkPolicyConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(networkPolicyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRunConfig: pulumi.decodeObjectInput(
        map['cloudRunConfig'],
        CloudRunConfigResponseContainerV1beta1.fromMap,
      ),
      configConnectorConfig: pulumi.decodeObjectInput(
        map['configConnectorConfig'],
        ConfigConnectorConfigResponseContainerV1beta1.fromMap,
      ),
      dnsCacheConfig: pulumi.decodeObjectInput(
        map['dnsCacheConfig'],
        DnsCacheConfigResponseContainerV1beta1.fromMap,
      ),
      gcePersistentDiskCsiDriverConfig: pulumi.decodeObjectInput(
        map['gcePersistentDiskCsiDriverConfig'],
        GcePersistentDiskCsiDriverConfigResponseContainerV1beta1.fromMap,
      ),
      gcpFilestoreCsiDriverConfig: pulumi.decodeObjectInput(
        map['gcpFilestoreCsiDriverConfig'],
        GcpFilestoreCsiDriverConfigResponseContainerV1beta1.fromMap,
      ),
      gcsFuseCsiDriverConfig: pulumi.decodeObjectInput(
        map['gcsFuseCsiDriverConfig'],
        GcsFuseCsiDriverConfigResponseContainerV1beta1.fromMap,
      ),
      gkeBackupAgentConfig: pulumi.decodeObjectInput(
        map['gkeBackupAgentConfig'],
        GkeBackupAgentConfigResponseContainerV1beta1.fromMap,
      ),
      horizontalPodAutoscaling: pulumi.decodeObjectInput(
        map['horizontalPodAutoscaling'],
        HorizontalPodAutoscalingResponseContainerV1beta1.fromMap,
      ),
      httpLoadBalancing: pulumi.decodeObjectInput(
        map['httpLoadBalancing'],
        HttpLoadBalancingResponseContainerV1beta1.fromMap,
      ),
      istioConfig: pulumi.decodeObjectInput(
        map['istioConfig'],
        IstioConfigResponse.fromMap,
      ),
      kalmConfig: pulumi.decodeObjectInput(
        map['kalmConfig'],
        KalmConfigResponse.fromMap,
      ),
      kubernetesDashboard: pulumi.decodeObjectInput(
        map['kubernetesDashboard'],
        KubernetesDashboardResponseContainerV1beta1.fromMap,
      ),
      networkPolicyConfig: pulumi.decodeObjectInput(
        map['networkPolicyConfig'],
        NetworkPolicyConfigResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
