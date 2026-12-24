// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_run_config.dart';
import 'config_connector_config.dart';
import 'dns_cache_config.dart';
import 'gce_persistent_disk_csi_driver_config.dart';
import 'gcp_filestore_csi_driver_config.dart';
import 'gcs_fuse_csi_driver_config.dart';
import 'gke_backup_agent_config.dart';
import 'horizontal_pod_autoscaling.dart';
import 'http_load_balancing.dart';
import 'kubernetes_dashboard.dart';
import 'network_policy_config.dart';

/// Configuration for the addons that can be automatically spun up in the cluster, enabling additional functionality.
class const AddonsConfig({
  /// Configuration for the Cloud Run addon, which allows the user to use a managed Knative service.
  final pulumi.Input<CloudRunConfig?>? cloudRunConfig,

  /// Configuration for the ConfigConnector add-on, a Kubernetes extension to manage hosted GCP services through the Kubernetes API
  final pulumi.Input<ConfigConnectorConfig?>? configConnectorConfig,

  /// Configuration for NodeLocalDNS, a dns cache running on cluster nodes
  final pulumi.Input<DnsCacheConfig?>? dnsCacheConfig,

  /// Configuration for the Compute Engine Persistent Disk CSI driver.
  final pulumi.Input<GcePersistentDiskCsiDriverConfig?>?
  gcePersistentDiskCsiDriverConfig,

  /// Configuration for the GCP Filestore CSI driver.
  final pulumi.Input<GcpFilestoreCsiDriverConfig?>? gcpFilestoreCsiDriverConfig,

  /// Configuration for the Cloud Storage Fuse CSI driver.
  final pulumi.Input<GcsFuseCsiDriverConfig?>? gcsFuseCsiDriverConfig,

  /// Configuration for the Backup for GKE agent addon.
  final pulumi.Input<GkeBackupAgentConfig?>? gkeBackupAgentConfig,

  /// Configuration for the horizontal pod autoscaling feature, which increases or decreases the number of replica pods a replication controller has based on the resource usage of the existing pods.
  final pulumi.Input<HorizontalPodAutoscaling?>? horizontalPodAutoscaling,

  /// Configuration for the HTTP (L7) load balancing controller addon, which makes it easy to set up HTTP load balancers for services in a cluster.
  final pulumi.Input<HttpLoadBalancing?>? httpLoadBalancing,

  /// Configuration for the Kubernetes Dashboard. This addon is deprecated, and will be disabled in 1.15. It is recommended to use the Cloud Console to manage and monitor your Kubernetes clusters, workloads and applications. For more information, see: https://cloud.google.com/kubernetes-engine/docs/concepts/dashboards
  final pulumi.Input<KubernetesDashboard?>? kubernetesDashboard,

  /// Configuration for NetworkPolicy. This only tracks whether the addon is enabled or not on the Master, it does not track whether network policy is enabled for the nodes.
  final pulumi.Input<NetworkPolicyConfig?>? networkPolicyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRunConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CloudRunConfig,
            Map<String, dynamic>
          >(cloudRunConfig, (value) => value.toMap()),
      'configConnectorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigConnectorConfig,
            Map<String, dynamic>
          >(configConnectorConfig, (value) => value.toMap()),
      'dnsCacheConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DnsCacheConfig,
            Map<String, dynamic>
          >(dnsCacheConfig, (value) => value.toMap()),
      'gcePersistentDiskCsiDriverConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GcePersistentDiskCsiDriverConfig,
            Map<String, dynamic>
          >(gcePersistentDiskCsiDriverConfig, (value) => value.toMap()),
      'gcpFilestoreCsiDriverConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GcpFilestoreCsiDriverConfig,
            Map<String, dynamic>
          >(gcpFilestoreCsiDriverConfig, (value) => value.toMap()),
      'gcsFuseCsiDriverConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GcsFuseCsiDriverConfig,
            Map<String, dynamic>
          >(gcsFuseCsiDriverConfig, (value) => value.toMap()),
      'gkeBackupAgentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GkeBackupAgentConfig,
            Map<String, dynamic>
          >(gkeBackupAgentConfig, (value) => value.toMap()),
      'horizontalPodAutoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            HorizontalPodAutoscaling,
            Map<String, dynamic>
          >(horizontalPodAutoscaling, (value) => value.toMap()),
      'httpLoadBalancing':
          ?pulumi.Input.mapOptionalInputValue<
            HttpLoadBalancing,
            Map<String, dynamic>
          >(httpLoadBalancing, (value) => value.toMap()),
      'kubernetesDashboard':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesDashboard,
            Map<String, dynamic>
          >(kubernetesDashboard, (value) => value.toMap()),
      'networkPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPolicyConfig,
            Map<String, dynamic>
          >(networkPolicyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRunConfig: pulumi.decodeOptionalObjectInput(
        map['cloudRunConfig'],
        CloudRunConfig.fromMap,
      ),
      configConnectorConfig: pulumi.decodeOptionalObjectInput(
        map['configConnectorConfig'],
        ConfigConnectorConfig.fromMap,
      ),
      dnsCacheConfig: pulumi.decodeOptionalObjectInput(
        map['dnsCacheConfig'],
        DnsCacheConfig.fromMap,
      ),
      gcePersistentDiskCsiDriverConfig: pulumi.decodeOptionalObjectInput(
        map['gcePersistentDiskCsiDriverConfig'],
        GcePersistentDiskCsiDriverConfig.fromMap,
      ),
      gcpFilestoreCsiDriverConfig: pulumi.decodeOptionalObjectInput(
        map['gcpFilestoreCsiDriverConfig'],
        GcpFilestoreCsiDriverConfig.fromMap,
      ),
      gcsFuseCsiDriverConfig: pulumi.decodeOptionalObjectInput(
        map['gcsFuseCsiDriverConfig'],
        GcsFuseCsiDriverConfig.fromMap,
      ),
      gkeBackupAgentConfig: pulumi.decodeOptionalObjectInput(
        map['gkeBackupAgentConfig'],
        GkeBackupAgentConfig.fromMap,
      ),
      horizontalPodAutoscaling: pulumi.decodeOptionalObjectInput(
        map['horizontalPodAutoscaling'],
        HorizontalPodAutoscaling.fromMap,
      ),
      httpLoadBalancing: pulumi.decodeOptionalObjectInput(
        map['httpLoadBalancing'],
        HttpLoadBalancing.fromMap,
      ),
      kubernetesDashboard: pulumi.decodeOptionalObjectInput(
        map['kubernetesDashboard'],
        KubernetesDashboard.fromMap,
      ),
      networkPolicyConfig: pulumi.decodeOptionalObjectInput(
        map['networkPolicyConfig'],
        NetworkPolicyConfig.fromMap,
      ),
    );
  }
}
