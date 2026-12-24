// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_pod_ranges_config.dart';
import 'addons_config.dart';
import 'authenticator_groups_config.dart';
import 'binary_authorization.dart';
import 'cluster_autoscaling.dart';
import 'cluster_network_performance_config.dart';
import 'cluster_update_desired_datapath_provider.dart';
import 'cluster_update_desired_private_ipv6_google_access.dart';
import 'cluster_update_desired_stack_type.dart';
import 'cost_management_config.dart';
import 'database_encryption.dart';
import 'default_snat_status.dart';
import 'dnsconfig.dart';
import 'fleet.dart';
import 'gateway_apiconfig.dart';
import 'gcfs_config.dart';
import 'identity_service_config.dart';
import 'ilbsubsetting_config.dart';
import 'intra_node_visibility_config.dart';
import 'k8s_beta_apiconfig.dart';
import 'logging_config.dart';
import 'master_authorized_networks_config.dart';
import 'mesh_certificates.dart';
import 'monitoring_config.dart';
import 'network_tags.dart';
import 'node_pool_autoscaling.dart';
import 'node_pool_logging_config.dart';
import 'notification_config.dart';
import 'parent_product_config.dart';
import 'private_cluster_config.dart';
import 'release_channel.dart';
import 'resource_manager_tags.dart';
import 'resource_usage_export_config.dart';
import 'security_posture_config.dart';
import 'service_external_ips_config.dart';
import 'shielded_nodes.dart';
import 'vertical_pod_autoscaling.dart';
import 'workload_identity_config.dart';
import 'workload_policy_config.dart';

/// ClusterUpdate describes an update to the cluster. Exactly one update can be applied to a cluster with each request, so at most one field can be provided.
class const ClusterUpdate({
  /// The additional pod ranges to be added to the cluster. These pod ranges can be used by node pools to allocate pod IPs.
  final pulumi.Input<AdditionalPodRangesConfig?>? additionalPodRangesConfig,

  /// Configurations for the various addons available to run in the cluster.
  final pulumi.Input<AddonsConfig?>? desiredAddonsConfig,

  /// The desired authenticator groups config for the cluster.
  final pulumi.Input<AuthenticatorGroupsConfig?>?
  desiredAuthenticatorGroupsConfig,

  /// The desired workload policy configuration for the autopilot cluster.
  final pulumi.Input<WorkloadPolicyConfig?>?
  desiredAutopilotWorkloadPolicyConfig,

  /// The desired configuration options for the Binary Authorization feature.
  final pulumi.Input<BinaryAuthorization?>? desiredBinaryAuthorization,

  /// Cluster-level autoscaling configuration.
  final pulumi.Input<ClusterAutoscaling?>? desiredClusterAutoscaling,

  /// The desired configuration for the fine-grained cost management feature.
  final pulumi.Input<CostManagementConfig?>? desiredCostManagementConfig,

  /// Configuration of etcd encryption.
  final pulumi.Input<DatabaseEncryption?>? desiredDatabaseEncryption,

  /// The desired datapath provider for the cluster.
  final pulumi.Input<ClusterUpdateDesiredDatapathProvider?>?
  desiredDatapathProvider,

  /// The desired status of whether to disable default sNAT for this cluster.
  final pulumi.Input<DefaultSnatStatus?>? desiredDefaultSnatStatus,

  /// DNSConfig contains clusterDNS config for this cluster.
  final pulumi.Input<DNSConfig?>? desiredDnsConfig,

  /// Enable/Disable FQDN Network Policy for the cluster.
  final pulumi.Input<bool?>? desiredEnableFqdnNetworkPolicy,

  /// Enable/Disable private endpoint for the cluster's master.
  final pulumi.Input<bool?>? desiredEnablePrivateEndpoint,

  /// The desired fleet configuration for the cluster.
  final pulumi.Input<Fleet?>? desiredFleet,

  /// The desired config of Gateway API on this cluster.
  final pulumi.Input<GatewayAPIConfig?>? desiredGatewayApiConfig,

  /// The desired GCFS config for the cluster
  final pulumi.Input<GcfsConfig?>? desiredGcfsConfig,

  /// The desired Identity Service component configuration.
  final pulumi.Input<IdentityServiceConfig?>? desiredIdentityServiceConfig,

  /// The desired image type for the node pool. NOTE: Set the "desired_node_pool" field as well.
  final pulumi.Input<String?>? desiredImageType,

  /// The desired config of Intra-node visibility.
  final pulumi.Input<IntraNodeVisibilityConfig?>?
  desiredIntraNodeVisibilityConfig,

  /// Desired Beta APIs to be enabled for cluster.
  final pulumi.Input<K8sBetaAPIConfig?>? desiredK8sBetaApis,

  /// The desired L4 Internal Load Balancer Subsetting configuration.
  final pulumi.Input<ILBSubsettingConfig?>? desiredL4ilbSubsettingConfig,

  /// The desired list of Google Compute Engine [zones](https://cloud.google.com/compute/docs/zones#available) in which the cluster's nodes should be located. This list must always include the cluster's primary zone. Warning: changing cluster locations will update the locations of all node pools and will result in nodes being added and/or removed.
  final pulumi.Input<List<String>?>? desiredLocations,

  /// The desired logging configuration.
  final pulumi.Input<LoggingConfig?>? desiredLoggingConfig,

  /// The logging service the cluster should use to write logs. Currently available options: * `logging.googleapis.com/kubernetes` - The Cloud Logging service with a Kubernetes-native resource model * `logging.googleapis.com` - The legacy Cloud Logging service (no longer available as of GKE 1.15). * `none` - no logs will be exported from the cluster. If left as an empty string,`logging.googleapis.com/kubernetes` will be used for GKE 1.14+ or `logging.googleapis.com` for earlier versions.
  final pulumi.Input<String?>? desiredLoggingService,

  /// The desired configuration options for master authorized networks feature.
  final pulumi.Input<MasterAuthorizedNetworksConfig?>?
  desiredMasterAuthorizedNetworksConfig,

  /// The Kubernetes version to change the master to. Users may specify either explicit versions offered by Kubernetes Engine or version aliases, which have the following behavior: - "latest": picks the highest valid Kubernetes version - "1.X": picks the highest valid patch+gke.N patch in the 1.X version - "1.X.Y": picks the highest valid gke.N patch in the 1.X.Y version - "1.X.Y-gke.N": picks an explicit Kubernetes version - "-": picks the default Kubernetes version
  final pulumi.Input<String?>? desiredMasterVersion,

  /// Configuration for issuance of mTLS keys and certificates to Kubernetes pods.
  final pulumi.Input<MeshCertificates?>? desiredMeshCertificates,

  /// The desired monitoring configuration.
  final pulumi.Input<MonitoringConfig?>? desiredMonitoringConfig,

  /// The monitoring service the cluster should use to write metrics. Currently available options: * "monitoring.googleapis.com/kubernetes" - The Cloud Monitoring service with a Kubernetes-native resource model * `monitoring.googleapis.com` - The legacy Cloud Monitoring service (no longer available as of GKE 1.15). * `none` - No metrics will be exported from the cluster. If left as an empty string,`monitoring.googleapis.com/kubernetes` will be used for GKE 1.14+ or `monitoring.googleapis.com` for earlier versions.
  final pulumi.Input<String?>? desiredMonitoringService,

  /// The desired network performance config.
  final pulumi.Input<ClusterNetworkPerformanceConfig?>?
  desiredNetworkPerformanceConfig,

  /// The desired network tags that apply to all auto-provisioned node pools in autopilot clusters and node auto-provisioning enabled clusters.
  final pulumi.Input<NetworkTags?>? desiredNodePoolAutoConfigNetworkTags,

  /// The desired resource manager tags that apply to all auto-provisioned node pools in autopilot clusters and node auto-provisioning enabled clusters.
  final pulumi.Input<ResourceManagerTags?>?
  desiredNodePoolAutoConfigResourceManagerTags,

  /// Autoscaler configuration for the node pool specified in desired_node_pool_id. If there is only one pool in the cluster and desired_node_pool_id is not provided then the change applies to that single node pool.
  final pulumi.Input<NodePoolAutoscaling?>? desiredNodePoolAutoscaling,

  /// The node pool to be upgraded. This field is mandatory if "desired_node_version", "desired_image_family" or "desired_node_pool_autoscaling" is specified and there is more than one node pool on the cluster.
  final pulumi.Input<String?>? desiredNodePoolId,

  /// The desired node pool logging configuration defaults for the cluster.
  final pulumi.Input<NodePoolLoggingConfig?>? desiredNodePoolLoggingConfig,

  /// The Kubernetes version to change the nodes to (typically an upgrade). Users may specify either explicit versions offered by Kubernetes Engine or version aliases, which have the following behavior: - "latest": picks the highest valid Kubernetes version - "1.X": picks the highest valid patch+gke.N patch in the 1.X version - "1.X.Y": picks the highest valid gke.N patch in the 1.X.Y version - "1.X.Y-gke.N": picks an explicit Kubernetes version - "-": picks the Kubernetes master version
  final pulumi.Input<String?>? desiredNodeVersion,

  /// The desired notification configuration.
  final pulumi.Input<NotificationConfig?>? desiredNotificationConfig,

  /// The desired parent product config for the cluster.
  final pulumi.Input<ParentProductConfig?>? desiredParentProductConfig,

  /// The desired private cluster configuration.
  final pulumi.Input<PrivateClusterConfig?>? desiredPrivateClusterConfig,

  /// The desired state of IPv6 connectivity to Google Services.
  final pulumi.Input<ClusterUpdateDesiredPrivateIpv6GoogleAccess?>?
  desiredPrivateIpv6GoogleAccess,

  /// The desired release channel configuration.
  final pulumi.Input<ReleaseChannel?>? desiredReleaseChannel,

  /// The desired configuration for exporting resource usage.
  final pulumi.Input<ResourceUsageExportConfig?>?
  desiredResourceUsageExportConfig,

  /// Enable/Disable Security Posture API features for the cluster.
  final pulumi.Input<SecurityPostureConfig?>? desiredSecurityPostureConfig,

  /// ServiceExternalIPsConfig specifies the config for the use of Services with ExternalIPs field.
  final pulumi.Input<ServiceExternalIPsConfig?>?
  desiredServiceExternalIpsConfig,

  /// Configuration for Shielded Nodes.
  final pulumi.Input<ShieldedNodes?>? desiredShieldedNodes,

  /// The desired stack type of the cluster. If a stack type is provided and does not match the current stack type of the cluster, update will attempt to change the stack type to the new type.
  final pulumi.Input<ClusterUpdateDesiredStackType?>? desiredStackType,

  /// Cluster-level Vertical Pod Autoscaling configuration.
  final pulumi.Input<VerticalPodAutoscaling?>? desiredVerticalPodAutoscaling,

  /// Configuration for Workload Identity.
  final pulumi.Input<WorkloadIdentityConfig?>? desiredWorkloadIdentityConfig,

  /// Kubernetes open source beta apis enabled on the cluster. Only beta apis
  final pulumi.Input<K8sBetaAPIConfig?>? enableK8sBetaApis,

  /// The current etag of the cluster. If an etag is provided and does not match the current etag of the cluster, update will be blocked and an ABORTED error will be returned.
  final pulumi.Input<String?>? etag,

  /// The additional pod ranges that are to be removed from the cluster. The pod ranges specified here must have been specified earlier in the 'additional_pod_ranges_config' argument.
  final pulumi.Input<AdditionalPodRangesConfig?>?
  removedAdditionalPodRangesConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalPodRangesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AdditionalPodRangesConfig,
            Map<String, dynamic>
          >(additionalPodRangesConfig, (value) => value.toMap()),
      'desiredAddonsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AddonsConfig,
            Map<String, dynamic>
          >(desiredAddonsConfig, (value) => value.toMap()),
      'desiredAuthenticatorGroupsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AuthenticatorGroupsConfig,
            Map<String, dynamic>
          >(desiredAuthenticatorGroupsConfig, (value) => value.toMap()),
      'desiredAutopilotWorkloadPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadPolicyConfig,
            Map<String, dynamic>
          >(desiredAutopilotWorkloadPolicyConfig, (value) => value.toMap()),
      'desiredBinaryAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryAuthorization,
            Map<String, dynamic>
          >(desiredBinaryAuthorization, (value) => value.toMap()),
      'desiredClusterAutoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterAutoscaling,
            Map<String, dynamic>
          >(desiredClusterAutoscaling, (value) => value.toMap()),
      'desiredCostManagementConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CostManagementConfig,
            Map<String, dynamic>
          >(desiredCostManagementConfig, (value) => value.toMap()),
      'desiredDatabaseEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseEncryption,
            Map<String, dynamic>
          >(desiredDatabaseEncryption, (value) => value.toMap()),
      'desiredDatapathProvider':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUpdateDesiredDatapathProvider,
            String
          >(desiredDatapathProvider, (value) => value.wireValue),
      'desiredDefaultSnatStatus':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultSnatStatus,
            Map<String, dynamic>
          >(desiredDefaultSnatStatus, (value) => value.toMap()),
      'desiredDnsConfig':
          ?pulumi.Input.mapOptionalInputValue<DNSConfig, Map<String, dynamic>>(
            desiredDnsConfig,
            (value) => value.toMap(),
          ),
      'desiredEnableFqdnNetworkPolicy': ?desiredEnableFqdnNetworkPolicy,
      'desiredEnablePrivateEndpoint': ?desiredEnablePrivateEndpoint,
      'desiredFleet':
          ?pulumi.Input.mapOptionalInputValue<Fleet, Map<String, dynamic>>(
            desiredFleet,
            (value) => value.toMap(),
          ),
      'desiredGatewayApiConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayAPIConfig,
            Map<String, dynamic>
          >(desiredGatewayApiConfig, (value) => value.toMap()),
      'desiredGcfsConfig':
          ?pulumi.Input.mapOptionalInputValue<GcfsConfig, Map<String, dynamic>>(
            desiredGcfsConfig,
            (value) => value.toMap(),
          ),
      'desiredIdentityServiceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityServiceConfig,
            Map<String, dynamic>
          >(desiredIdentityServiceConfig, (value) => value.toMap()),
      'desiredImageType': ?desiredImageType,
      'desiredIntraNodeVisibilityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IntraNodeVisibilityConfig,
            Map<String, dynamic>
          >(desiredIntraNodeVisibilityConfig, (value) => value.toMap()),
      'desiredK8sBetaApis':
          ?pulumi.Input.mapOptionalInputValue<
            K8sBetaAPIConfig,
            Map<String, dynamic>
          >(desiredK8sBetaApis, (value) => value.toMap()),
      'desiredL4ilbSubsettingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ILBSubsettingConfig,
            Map<String, dynamic>
          >(desiredL4ilbSubsettingConfig, (value) => value.toMap()),
      'desiredLocations': ?desiredLocations,
      'desiredLoggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingConfig,
            Map<String, dynamic>
          >(desiredLoggingConfig, (value) => value.toMap()),
      'desiredLoggingService': ?desiredLoggingService,
      'desiredMasterAuthorizedNetworksConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MasterAuthorizedNetworksConfig,
            Map<String, dynamic>
          >(desiredMasterAuthorizedNetworksConfig, (value) => value.toMap()),
      'desiredMasterVersion': ?desiredMasterVersion,
      'desiredMeshCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            MeshCertificates,
            Map<String, dynamic>
          >(desiredMeshCertificates, (value) => value.toMap()),
      'desiredMonitoringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringConfig,
            Map<String, dynamic>
          >(desiredMonitoringConfig, (value) => value.toMap()),
      'desiredMonitoringService': ?desiredMonitoringService,
      'desiredNetworkPerformanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNetworkPerformanceConfig,
            Map<String, dynamic>
          >(desiredNetworkPerformanceConfig, (value) => value.toMap()),
      'desiredNodePoolAutoConfigNetworkTags':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkTags,
            Map<String, dynamic>
          >(desiredNodePoolAutoConfigNetworkTags, (value) => value.toMap()),
      'desiredNodePoolAutoConfigResourceManagerTags':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceManagerTags,
            Map<String, dynamic>
          >(
            desiredNodePoolAutoConfigResourceManagerTags,
            (value) => value.toMap(),
          ),
      'desiredNodePoolAutoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolAutoscaling,
            Map<String, dynamic>
          >(desiredNodePoolAutoscaling, (value) => value.toMap()),
      'desiredNodePoolId': ?desiredNodePoolId,
      'desiredNodePoolLoggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolLoggingConfig,
            Map<String, dynamic>
          >(desiredNodePoolLoggingConfig, (value) => value.toMap()),
      'desiredNodeVersion': ?desiredNodeVersion,
      'desiredNotificationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationConfig,
            Map<String, dynamic>
          >(desiredNotificationConfig, (value) => value.toMap()),
      'desiredParentProductConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ParentProductConfig,
            Map<String, dynamic>
          >(desiredParentProductConfig, (value) => value.toMap()),
      'desiredPrivateClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateClusterConfig,
            Map<String, dynamic>
          >(desiredPrivateClusterConfig, (value) => value.toMap()),
      'desiredPrivateIpv6GoogleAccess':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUpdateDesiredPrivateIpv6GoogleAccess,
            String
          >(desiredPrivateIpv6GoogleAccess, (value) => value.wireValue),
      'desiredReleaseChannel':
          ?pulumi.Input.mapOptionalInputValue<
            ReleaseChannel,
            Map<String, dynamic>
          >(desiredReleaseChannel, (value) => value.toMap()),
      'desiredResourceUsageExportConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceUsageExportConfig,
            Map<String, dynamic>
          >(desiredResourceUsageExportConfig, (value) => value.toMap()),
      'desiredSecurityPostureConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureConfig,
            Map<String, dynamic>
          >(desiredSecurityPostureConfig, (value) => value.toMap()),
      'desiredServiceExternalIpsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceExternalIPsConfig,
            Map<String, dynamic>
          >(desiredServiceExternalIpsConfig, (value) => value.toMap()),
      'desiredShieldedNodes':
          ?pulumi.Input.mapOptionalInputValue<
            ShieldedNodes,
            Map<String, dynamic>
          >(desiredShieldedNodes, (value) => value.toMap()),
      'desiredStackType':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUpdateDesiredStackType,
            String
          >(desiredStackType, (value) => value.wireValue),
      'desiredVerticalPodAutoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            VerticalPodAutoscaling,
            Map<String, dynamic>
          >(desiredVerticalPodAutoscaling, (value) => value.toMap()),
      'desiredWorkloadIdentityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadIdentityConfig,
            Map<String, dynamic>
          >(desiredWorkloadIdentityConfig, (value) => value.toMap()),
      'enableK8sBetaApis':
          ?pulumi.Input.mapOptionalInputValue<
            K8sBetaAPIConfig,
            Map<String, dynamic>
          >(enableK8sBetaApis, (value) => value.toMap()),
      'etag': ?etag,
      'removedAdditionalPodRangesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AdditionalPodRangesConfig,
            Map<String, dynamic>
          >(removedAdditionalPodRangesConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalPodRangesConfig: pulumi.decodeOptionalObjectInput(
        map['additionalPodRangesConfig'],
        AdditionalPodRangesConfig.fromMap,
      ),
      desiredAddonsConfig: pulumi.decodeOptionalObjectInput(
        map['desiredAddonsConfig'],
        AddonsConfig.fromMap,
      ),
      desiredAuthenticatorGroupsConfig: pulumi.decodeOptionalObjectInput(
        map['desiredAuthenticatorGroupsConfig'],
        AuthenticatorGroupsConfig.fromMap,
      ),
      desiredAutopilotWorkloadPolicyConfig: pulumi.decodeOptionalObjectInput(
        map['desiredAutopilotWorkloadPolicyConfig'],
        WorkloadPolicyConfig.fromMap,
      ),
      desiredBinaryAuthorization: pulumi.decodeOptionalObjectInput(
        map['desiredBinaryAuthorization'],
        BinaryAuthorization.fromMap,
      ),
      desiredClusterAutoscaling: pulumi.decodeOptionalObjectInput(
        map['desiredClusterAutoscaling'],
        ClusterAutoscaling.fromMap,
      ),
      desiredCostManagementConfig: pulumi.decodeOptionalObjectInput(
        map['desiredCostManagementConfig'],
        CostManagementConfig.fromMap,
      ),
      desiredDatabaseEncryption: pulumi.decodeOptionalObjectInput(
        map['desiredDatabaseEncryption'],
        DatabaseEncryption.fromMap,
      ),
      desiredDatapathProvider: pulumi.decodeEnumOptionalInput(
        map['desiredDatapathProvider'],
        ClusterUpdateDesiredDatapathProvider.fromValue,
      ),
      desiredDefaultSnatStatus: pulumi.decodeOptionalObjectInput(
        map['desiredDefaultSnatStatus'],
        DefaultSnatStatus.fromMap,
      ),
      desiredDnsConfig: pulumi.decodeOptionalObjectInput(
        map['desiredDnsConfig'],
        DNSConfig.fromMap,
      ),
      desiredEnableFqdnNetworkPolicy: pulumi.decodeOptionalInput(
        map['desiredEnableFqdnNetworkPolicy'],
        pulumi.decodeBool,
      ),
      desiredEnablePrivateEndpoint: pulumi.decodeOptionalInput(
        map['desiredEnablePrivateEndpoint'],
        pulumi.decodeBool,
      ),
      desiredFleet: pulumi.decodeOptionalObjectInput(
        map['desiredFleet'],
        Fleet.fromMap,
      ),
      desiredGatewayApiConfig: pulumi.decodeOptionalObjectInput(
        map['desiredGatewayApiConfig'],
        GatewayAPIConfig.fromMap,
      ),
      desiredGcfsConfig: pulumi.decodeOptionalObjectInput(
        map['desiredGcfsConfig'],
        GcfsConfig.fromMap,
      ),
      desiredIdentityServiceConfig: pulumi.decodeOptionalObjectInput(
        map['desiredIdentityServiceConfig'],
        IdentityServiceConfig.fromMap,
      ),
      desiredImageType: pulumi.decodeOptionalInput(
        map['desiredImageType'],
        pulumi.decodeString,
      ),
      desiredIntraNodeVisibilityConfig: pulumi.decodeOptionalObjectInput(
        map['desiredIntraNodeVisibilityConfig'],
        IntraNodeVisibilityConfig.fromMap,
      ),
      desiredK8sBetaApis: pulumi.decodeOptionalObjectInput(
        map['desiredK8sBetaApis'],
        K8sBetaAPIConfig.fromMap,
      ),
      desiredL4ilbSubsettingConfig: pulumi.decodeOptionalObjectInput(
        map['desiredL4ilbSubsettingConfig'],
        ILBSubsettingConfig.fromMap,
      ),
      desiredLocations: pulumi.decodeOptionalInput(
        map['desiredLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      desiredLoggingConfig: pulumi.decodeOptionalObjectInput(
        map['desiredLoggingConfig'],
        LoggingConfig.fromMap,
      ),
      desiredLoggingService: pulumi.decodeOptionalInput(
        map['desiredLoggingService'],
        pulumi.decodeString,
      ),
      desiredMasterAuthorizedNetworksConfig: pulumi.decodeOptionalObjectInput(
        map['desiredMasterAuthorizedNetworksConfig'],
        MasterAuthorizedNetworksConfig.fromMap,
      ),
      desiredMasterVersion: pulumi.decodeOptionalInput(
        map['desiredMasterVersion'],
        pulumi.decodeString,
      ),
      desiredMeshCertificates: pulumi.decodeOptionalObjectInput(
        map['desiredMeshCertificates'],
        MeshCertificates.fromMap,
      ),
      desiredMonitoringConfig: pulumi.decodeOptionalObjectInput(
        map['desiredMonitoringConfig'],
        MonitoringConfig.fromMap,
      ),
      desiredMonitoringService: pulumi.decodeOptionalInput(
        map['desiredMonitoringService'],
        pulumi.decodeString,
      ),
      desiredNetworkPerformanceConfig: pulumi.decodeOptionalObjectInput(
        map['desiredNetworkPerformanceConfig'],
        ClusterNetworkPerformanceConfig.fromMap,
      ),
      desiredNodePoolAutoConfigNetworkTags: pulumi.decodeOptionalObjectInput(
        map['desiredNodePoolAutoConfigNetworkTags'],
        NetworkTags.fromMap,
      ),
      desiredNodePoolAutoConfigResourceManagerTags: pulumi
          .decodeOptionalObjectInput(
            map['desiredNodePoolAutoConfigResourceManagerTags'],
            ResourceManagerTags.fromMap,
          ),
      desiredNodePoolAutoscaling: pulumi.decodeOptionalObjectInput(
        map['desiredNodePoolAutoscaling'],
        NodePoolAutoscaling.fromMap,
      ),
      desiredNodePoolId: pulumi.decodeOptionalInput(
        map['desiredNodePoolId'],
        pulumi.decodeString,
      ),
      desiredNodePoolLoggingConfig: pulumi.decodeOptionalObjectInput(
        map['desiredNodePoolLoggingConfig'],
        NodePoolLoggingConfig.fromMap,
      ),
      desiredNodeVersion: pulumi.decodeOptionalInput(
        map['desiredNodeVersion'],
        pulumi.decodeString,
      ),
      desiredNotificationConfig: pulumi.decodeOptionalObjectInput(
        map['desiredNotificationConfig'],
        NotificationConfig.fromMap,
      ),
      desiredParentProductConfig: pulumi.decodeOptionalObjectInput(
        map['desiredParentProductConfig'],
        ParentProductConfig.fromMap,
      ),
      desiredPrivateClusterConfig: pulumi.decodeOptionalObjectInput(
        map['desiredPrivateClusterConfig'],
        PrivateClusterConfig.fromMap,
      ),
      desiredPrivateIpv6GoogleAccess: pulumi.decodeEnumOptionalInput(
        map['desiredPrivateIpv6GoogleAccess'],
        ClusterUpdateDesiredPrivateIpv6GoogleAccess.fromValue,
      ),
      desiredReleaseChannel: pulumi.decodeOptionalObjectInput(
        map['desiredReleaseChannel'],
        ReleaseChannel.fromMap,
      ),
      desiredResourceUsageExportConfig: pulumi.decodeOptionalObjectInput(
        map['desiredResourceUsageExportConfig'],
        ResourceUsageExportConfig.fromMap,
      ),
      desiredSecurityPostureConfig: pulumi.decodeOptionalObjectInput(
        map['desiredSecurityPostureConfig'],
        SecurityPostureConfig.fromMap,
      ),
      desiredServiceExternalIpsConfig: pulumi.decodeOptionalObjectInput(
        map['desiredServiceExternalIpsConfig'],
        ServiceExternalIPsConfig.fromMap,
      ),
      desiredShieldedNodes: pulumi.decodeOptionalObjectInput(
        map['desiredShieldedNodes'],
        ShieldedNodes.fromMap,
      ),
      desiredStackType: pulumi.decodeEnumOptionalInput(
        map['desiredStackType'],
        ClusterUpdateDesiredStackType.fromValue,
      ),
      desiredVerticalPodAutoscaling: pulumi.decodeOptionalObjectInput(
        map['desiredVerticalPodAutoscaling'],
        VerticalPodAutoscaling.fromMap,
      ),
      desiredWorkloadIdentityConfig: pulumi.decodeOptionalObjectInput(
        map['desiredWorkloadIdentityConfig'],
        WorkloadIdentityConfig.fromMap,
      ),
      enableK8sBetaApis: pulumi.decodeOptionalObjectInput(
        map['enableK8sBetaApis'],
        K8sBetaAPIConfig.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      removedAdditionalPodRangesConfig: pulumi.decodeOptionalObjectInput(
        map['removedAdditionalPodRangesConfig'],
        AdditionalPodRangesConfig.fromMap,
      ),
    );
  }
}
