// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_run_config_container_v1beta1.dart';
import 'config_connector_config_container_v1beta1.dart';
import 'dns_cache_config_container_v1beta1.dart';
import 'gce_persistent_disk_csi_driver_config_container_v1beta1.dart';
import 'gcp_filestore_csi_driver_config_container_v1beta1.dart';
import 'gcs_fuse_csi_driver_config_container_v1beta1.dart';
import 'gke_backup_agent_config_container_v1beta1.dart';
import 'horizontal_pod_autoscaling_container_v1beta1.dart';
import 'http_load_balancing_container_v1beta1.dart';
import 'istio_config.dart';
import 'kalm_config.dart';
import 'kubernetes_dashboard_container_v1beta1.dart';
import 'network_policy_config_container_v1beta1.dart';

/// Configuration for the addons that can be automatically spun up in the cluster, enabling additional functionality.
class const AddonsConfigContainerV1beta1({
  /// Configuration for the Cloud Run addon. The `IstioConfig` addon must be enabled in order to enable Cloud Run addon. This option can only be enabled at cluster creation time.
  final pulumi.Input<CloudRunConfigContainerV1beta1?>? cloudRunConfig,

  /// Configuration for the ConfigConnector add-on, a Kubernetes extension to manage hosted GCP services through the Kubernetes API
  final pulumi.Input<ConfigConnectorConfigContainerV1beta1?>?
  configConnectorConfig,

  /// Configuration for NodeLocalDNS, a dns cache running on cluster nodes
  final pulumi.Input<DnsCacheConfigContainerV1beta1?>? dnsCacheConfig,

  /// Configuration for the Compute Engine Persistent Disk CSI driver.
  final pulumi.Input<GcePersistentDiskCsiDriverConfigContainerV1beta1?>?
  gcePersistentDiskCsiDriverConfig,

  /// Configuration for the GCP Filestore CSI driver.
  final pulumi.Input<GcpFilestoreCsiDriverConfigContainerV1beta1?>?
  gcpFilestoreCsiDriverConfig,

  /// Configuration for the Cloud Storage Fuse CSI driver.
  final pulumi.Input<GcsFuseCsiDriverConfigContainerV1beta1?>?
  gcsFuseCsiDriverConfig,

  /// Configuration for the Backup for GKE agent addon.
  final pulumi.Input<GkeBackupAgentConfigContainerV1beta1?>?
  gkeBackupAgentConfig,

  /// Configuration for the horizontal pod autoscaling feature, which increases or decreases the number of replica pods a replication controller has based on the resource usage of the existing pods.
  final pulumi.Input<HorizontalPodAutoscalingContainerV1beta1?>?
  horizontalPodAutoscaling,

  /// Configuration for the HTTP (L7) load balancing controller addon, which makes it easy to set up HTTP load balancers for services in a cluster.
  final pulumi.Input<HttpLoadBalancingContainerV1beta1?>? httpLoadBalancing,

  /// Configuration for Istio, an open platform to connect, manage, and secure microservices.
  final pulumi.Input<IstioConfig?>? istioConfig,

  /// Configuration for the KALM addon, which manages the lifecycle of k8s applications.
  final pulumi.Input<KalmConfig?>? kalmConfig,

  /// Configuration for the Kubernetes Dashboard. This addon is deprecated, and will be disabled in 1.15. It is recommended to use the Cloud Console to manage and monitor your Kubernetes clusters, workloads and applications. For more information, see: https://cloud.google.com/kubernetes-engine/docs/concepts/dashboards
  final pulumi.Input<KubernetesDashboardContainerV1beta1?>? kubernetesDashboard,

  /// Configuration for NetworkPolicy. This only tracks whether the addon is enabled or not on the Master, it does not track whether network policy is enabled for the nodes.
  final pulumi.Input<NetworkPolicyConfigContainerV1beta1?>? networkPolicyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRunConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CloudRunConfigContainerV1beta1,
            Map<String, dynamic>
          >(cloudRunConfig, (value) => value.toMap()),
      'configConnectorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigConnectorConfigContainerV1beta1,
            Map<String, dynamic>
          >(configConnectorConfig, (value) => value.toMap()),
      'dnsCacheConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DnsCacheConfigContainerV1beta1,
            Map<String, dynamic>
          >(dnsCacheConfig, (value) => value.toMap()),
      'gcePersistentDiskCsiDriverConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GcePersistentDiskCsiDriverConfigContainerV1beta1,
            Map<String, dynamic>
          >(gcePersistentDiskCsiDriverConfig, (value) => value.toMap()),
      'gcpFilestoreCsiDriverConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GcpFilestoreCsiDriverConfigContainerV1beta1,
            Map<String, dynamic>
          >(gcpFilestoreCsiDriverConfig, (value) => value.toMap()),
      'gcsFuseCsiDriverConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GcsFuseCsiDriverConfigContainerV1beta1,
            Map<String, dynamic>
          >(gcsFuseCsiDriverConfig, (value) => value.toMap()),
      'gkeBackupAgentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GkeBackupAgentConfigContainerV1beta1,
            Map<String, dynamic>
          >(gkeBackupAgentConfig, (value) => value.toMap()),
      'horizontalPodAutoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            HorizontalPodAutoscalingContainerV1beta1,
            Map<String, dynamic>
          >(horizontalPodAutoscaling, (value) => value.toMap()),
      'httpLoadBalancing':
          ?pulumi.Input.mapOptionalInputValue<
            HttpLoadBalancingContainerV1beta1,
            Map<String, dynamic>
          >(httpLoadBalancing, (value) => value.toMap()),
      'istioConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IstioConfig,
            Map<String, dynamic>
          >(istioConfig, (value) => value.toMap()),
      'kalmConfig':
          ?pulumi.Input.mapOptionalInputValue<KalmConfig, Map<String, dynamic>>(
            kalmConfig,
            (value) => value.toMap(),
          ),
      'kubernetesDashboard':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesDashboardContainerV1beta1,
            Map<String, dynamic>
          >(kubernetesDashboard, (value) => value.toMap()),
      'networkPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPolicyConfigContainerV1beta1,
            Map<String, dynamic>
          >(networkPolicyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRunConfig: pulumi.decodeOptionalObjectInput(
        map['cloudRunConfig'],
        CloudRunConfigContainerV1beta1.fromMap,
      ),
      configConnectorConfig: pulumi.decodeOptionalObjectInput(
        map['configConnectorConfig'],
        ConfigConnectorConfigContainerV1beta1.fromMap,
      ),
      dnsCacheConfig: pulumi.decodeOptionalObjectInput(
        map['dnsCacheConfig'],
        DnsCacheConfigContainerV1beta1.fromMap,
      ),
      gcePersistentDiskCsiDriverConfig: pulumi.decodeOptionalObjectInput(
        map['gcePersistentDiskCsiDriverConfig'],
        GcePersistentDiskCsiDriverConfigContainerV1beta1.fromMap,
      ),
      gcpFilestoreCsiDriverConfig: pulumi.decodeOptionalObjectInput(
        map['gcpFilestoreCsiDriverConfig'],
        GcpFilestoreCsiDriverConfigContainerV1beta1.fromMap,
      ),
      gcsFuseCsiDriverConfig: pulumi.decodeOptionalObjectInput(
        map['gcsFuseCsiDriverConfig'],
        GcsFuseCsiDriverConfigContainerV1beta1.fromMap,
      ),
      gkeBackupAgentConfig: pulumi.decodeOptionalObjectInput(
        map['gkeBackupAgentConfig'],
        GkeBackupAgentConfigContainerV1beta1.fromMap,
      ),
      horizontalPodAutoscaling: pulumi.decodeOptionalObjectInput(
        map['horizontalPodAutoscaling'],
        HorizontalPodAutoscalingContainerV1beta1.fromMap,
      ),
      httpLoadBalancing: pulumi.decodeOptionalObjectInput(
        map['httpLoadBalancing'],
        HttpLoadBalancingContainerV1beta1.fromMap,
      ),
      istioConfig: pulumi.decodeOptionalObjectInput(
        map['istioConfig'],
        IstioConfig.fromMap,
      ),
      kalmConfig: pulumi.decodeOptionalObjectInput(
        map['kalmConfig'],
        KalmConfig.fromMap,
      ),
      kubernetesDashboard: pulumi.decodeOptionalObjectInput(
        map['kubernetesDashboard'],
        KubernetesDashboardContainerV1beta1.fromMap,
      ),
      networkPolicyConfig: pulumi.decodeOptionalObjectInput(
        map['networkPolicyConfig'],
        NetworkPolicyConfigContainerV1beta1.fromMap,
      ),
    );
  }
}
