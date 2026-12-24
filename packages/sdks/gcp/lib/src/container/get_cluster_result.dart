// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_addons_config.dart';
import 'get_cluster_anonymous_authentication_config.dart';
import 'get_cluster_authenticator_groups_config.dart';
import 'get_cluster_autopilot_cluster_policy_config.dart';
import 'get_cluster_binary_authorization.dart';
import 'get_cluster_cluster_autoscaling.dart';
import 'get_cluster_cluster_telemetry.dart';
import 'get_cluster_confidential_node.dart';
import 'get_cluster_control_plane_endpoints_config.dart';
import 'get_cluster_cost_management_config.dart';
import 'get_cluster_database_encryption.dart';
import 'get_cluster_default_snat_status.dart';
import 'get_cluster_dns_config.dart';
import 'get_cluster_enable_k8s_beta_api.dart';
import 'get_cluster_enterprise_config.dart';
import 'get_cluster_fleet.dart';
import 'get_cluster_gateway_api_config.dart';
import 'get_cluster_gke_auto_upgrade_config.dart';
import 'get_cluster_identity_service_config.dart';
import 'get_cluster_ip_allocation_policy.dart';
import 'get_cluster_logging_config.dart';
import 'get_cluster_maintenance_policy.dart';
import 'get_cluster_managed_machine_learning_diagnostics_config.dart';
import 'get_cluster_managed_opentelemetry_config.dart';
import 'get_cluster_master_auth.dart';
import 'get_cluster_master_authorized_networks_config.dart';
import 'get_cluster_mesh_certificate.dart';
import 'get_cluster_monitoring_config.dart';
import 'get_cluster_network_performance_config.dart';
import 'get_cluster_network_policy.dart';
import 'get_cluster_node_config.dart';
import 'get_cluster_node_creation_config.dart';
import 'get_cluster_node_pool.dart';
import 'get_cluster_node_pool_auto_config.dart';
import 'get_cluster_node_pool_default.dart';
import 'get_cluster_notification_config.dart';
import 'get_cluster_pod_autoscaling.dart';
import 'get_cluster_pod_security_policy_config.dart';
import 'get_cluster_private_cluster_config.dart';
import 'get_cluster_protect_config.dart';
import 'get_cluster_rbac_binding_config.dart';
import 'get_cluster_release_channel.dart';
import 'get_cluster_resource_usage_export_config.dart';
import 'get_cluster_rollback_safe_upgrade.dart';
import 'get_cluster_schedule_upgrade_config.dart';
import 'get_cluster_secret_manager_config.dart';
import 'get_cluster_secret_sync_config.dart';
import 'get_cluster_security_posture_config.dart';
import 'get_cluster_service_external_ips_config.dart';
import 'get_cluster_tpu_config.dart';
import 'get_cluster_user_managed_keys_config.dart';
import 'get_cluster_vertical_pod_autoscaling.dart';
import 'get_cluster_workload_alts_config.dart';
import 'get_cluster_workload_identity_config.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  final List<GetClusterAddonsConfig>? addonsConfigs,
  final bool? allowNetAdmin,
  final List<GetClusterAnonymousAuthenticationConfig>?
  anonymousAuthenticationConfigs,
  final List<GetClusterAuthenticatorGroupsConfig>? authenticatorGroupsConfigs,
  final List<GetClusterAutopilotClusterPolicyConfig>?
  autopilotClusterPolicyConfigs,
  final List<String>? autopilotPrivilegedAdmissions,
  final List<GetClusterBinaryAuthorization>? binaryAuthorizations,
  final List<GetClusterClusterAutoscaling>? clusterAutoscalings,
  final String? clusterIpv4Cidr,
  final List<GetClusterClusterTelemetry>? clusterTelemetries,
  final List<GetClusterConfidentialNode>? confidentialNodes,
  final List<GetClusterControlPlaneEndpointsConfig>?
  controlPlaneEndpointsConfigs,
  final List<GetClusterCostManagementConfig>? costManagementConfigs,
  final List<GetClusterDatabaseEncryption>? databaseEncryptions,
  final String? datapathProvider,
  final String? dataplaneOptimizationMode,
  final int? defaultMaxPodsPerNode,
  final List<GetClusterDefaultSnatStatus>? defaultSnatStatuses,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final String? description,
  final String? desiredEmulatedVersion,
  final bool? disableL4LbFirewallReconciliation,
  final List<GetClusterDnsConfig>? dnsConfigs,
  final Map<String, String>? effectiveLabels,
  final String? emulatedVersion,
  final bool? enableAutopilot,
  final bool? enableCiliumClusterwideNetworkPolicy,
  final bool? enableFqdnNetworkPolicy,
  final bool? enableIntranodeVisibility,
  final List<GetClusterEnableK8sBetaApi>? enableK8sBetaApis,
  final bool? enableKubernetesAlpha,
  final bool? enableL4IlbSubsetting,
  final bool? enableLegacyAbac,
  final bool? enableMultiNetworking,
  final bool? enableShieldedNodes,
  final bool? enableTpu,
  final String? endpoint,
  final List<GetClusterEnterpriseConfig>? enterpriseConfigs,
  final List<GetClusterFleet>? fleets,
  final List<GetClusterGatewayApiConfig>? gatewayApiConfigs,
  final List<GetClusterGkeAutoUpgradeConfig>? gkeAutoUpgradeConfigs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetClusterIdentityServiceConfig>? identityServiceConfigs,
  final bool? ignoreNodeCountChanges,
  final String? inTransitEncryptionConfig,
  final int? initialNodeCount,
  final List<GetClusterIpAllocationPolicy>? ipAllocationPolicies,
  final String? labelFingerprint,
  final String? location,
  final List<GetClusterLoggingConfig>? loggingConfigs,
  final String? loggingService,
  final List<GetClusterMaintenancePolicy>? maintenancePolicies,
  final List<GetClusterManagedMachineLearningDiagnosticsConfig>?
  managedMachineLearningDiagnosticsConfigs,
  final List<GetClusterManagedOpentelemetryConfig>? managedOpentelemetryConfigs,
  final List<GetClusterMasterAuthorizedNetworksConfig>?
  masterAuthorizedNetworksConfigs,
  final List<GetClusterMasterAuth>? masterAuths,
  final String? masterVersion,
  final List<GetClusterMeshCertificate>? meshCertificates,
  final String? minMasterVersion,
  final List<GetClusterMonitoringConfig>? monitoringConfigs,
  final String? monitoringService,
  final String? name,
  final String? network,
  final List<GetClusterNetworkPerformanceConfig>? networkPerformanceConfigs,
  final List<GetClusterNetworkPolicy>? networkPolicies,
  final String? networkingMode,
  final List<GetClusterNodeConfig>? nodeConfigs,
  final List<GetClusterNodeCreationConfig>? nodeCreationConfigs,
  final List<String>? nodeLocations,
  final List<GetClusterNodePoolAutoConfig>? nodePoolAutoConfigs,
  final List<GetClusterNodePoolDefault>? nodePoolDefaults,
  final List<GetClusterNodePool>? nodePools,
  final String? nodeVersion,
  final List<GetClusterNotificationConfig>? notificationConfigs,
  final String? operation,
  final List<GetClusterPodAutoscaling>? podAutoscalings,
  final List<GetClusterPodSecurityPolicyConfig>? podSecurityPolicyConfigs,
  final List<GetClusterPrivateClusterConfig>? privateClusterConfigs,
  final String? privateIpv6GoogleAccess,
  final String? project,
  final List<GetClusterProtectConfig>? protectConfigs,
  final Map<String, String>? pulumiLabels,
  final List<GetClusterRbacBindingConfig>? rbacBindingConfigs,
  final List<GetClusterReleaseChannel>? releaseChannels,
  final bool? removeDefaultNodePool,
  final Map<String, String>? resourceLabels,
  final List<GetClusterResourceUsageExportConfig>? resourceUsageExportConfigs,
  final List<GetClusterRollbackSafeUpgrade>? rollbackSafeUpgrades,
  final List<GetClusterScheduleUpgradeConfig>? scheduleUpgradeConfigs,
  final List<GetClusterSecretManagerConfig>? secretManagerConfigs,
  final List<GetClusterSecretSyncConfig>? secretSyncConfigs,
  final List<GetClusterSecurityPostureConfig>? securityPostureConfigs,
  final String? selfLink,
  final List<GetClusterServiceExternalIpsConfig>? serviceExternalIpsConfigs,
  final String? servicesIpv4Cidr,
  final bool? skipNodePoolRefresh,
  final String? subnetwork,
  final List<GetClusterTpuConfig>? tpuConfigs,
  final String? tpuIpv4CidrBlock,
  final List<GetClusterUserManagedKeysConfig>? userManagedKeysConfigs,
  final List<GetClusterVerticalPodAutoscaling>? verticalPodAutoscalings,
  final List<GetClusterWorkloadAltsConfig>? workloadAltsConfigs,
  final List<GetClusterWorkloadIdentityConfig>? workloadIdentityConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonsConfigs': ?switch (addonsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterAddonsConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'allowNetAdmin': ?allowNetAdmin,
      'anonymousAuthenticationConfigs':
          ?switch (anonymousAuthenticationConfigs) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetClusterAnonymousAuthenticationConfig,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'authenticatorGroupsConfigs': ?switch (authenticatorGroupsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterAuthenticatorGroupsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'autopilotClusterPolicyConfigs': ?switch (autopilotClusterPolicyConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterAutopilotClusterPolicyConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'autopilotPrivilegedAdmissions': ?autopilotPrivilegedAdmissions,
      'binaryAuthorizations': ?switch (binaryAuthorizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterBinaryAuthorization,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clusterAutoscalings': ?switch (clusterAutoscalings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterClusterAutoscaling,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clusterIpv4Cidr': ?clusterIpv4Cidr,
      'clusterTelemetries': ?switch (clusterTelemetries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterClusterTelemetry,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'confidentialNodes': ?switch (confidentialNodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterConfidentialNode,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'controlPlaneEndpointsConfigs': ?switch (controlPlaneEndpointsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterControlPlaneEndpointsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'costManagementConfigs': ?switch (costManagementConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterCostManagementConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'databaseEncryptions': ?switch (databaseEncryptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterDatabaseEncryption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'datapathProvider': ?datapathProvider,
      'dataplaneOptimizationMode': ?dataplaneOptimizationMode,
      'defaultMaxPodsPerNode': ?defaultMaxPodsPerNode,
      'defaultSnatStatuses': ?switch (defaultSnatStatuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterDefaultSnatStatus,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'desiredEmulatedVersion': ?desiredEmulatedVersion,
      'disableL4LbFirewallReconciliation': ?disableL4LbFirewallReconciliation,
      'dnsConfigs': ?switch (dnsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterDnsConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'effectiveLabels': ?effectiveLabels,
      'emulatedVersion': ?emulatedVersion,
      'enableAutopilot': ?enableAutopilot,
      'enableCiliumClusterwideNetworkPolicy':
          ?enableCiliumClusterwideNetworkPolicy,
      'enableFqdnNetworkPolicy': ?enableFqdnNetworkPolicy,
      'enableIntranodeVisibility': ?enableIntranodeVisibility,
      'enableK8sBetaApis': ?switch (enableK8sBetaApis) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterEnableK8sBetaApi,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'enableKubernetesAlpha': ?enableKubernetesAlpha,
      'enableL4IlbSubsetting': ?enableL4IlbSubsetting,
      'enableLegacyAbac': ?enableLegacyAbac,
      'enableMultiNetworking': ?enableMultiNetworking,
      'enableShieldedNodes': ?enableShieldedNodes,
      'enableTpu': ?enableTpu,
      'endpoint': ?endpoint,
      'enterpriseConfigs': ?switch (enterpriseConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterEnterpriseConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'fleets': ?switch (fleets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterFleet, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'gatewayApiConfigs': ?switch (gatewayApiConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterGatewayApiConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'gkeAutoUpgradeConfigs': ?switch (gkeAutoUpgradeConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterGkeAutoUpgradeConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identityServiceConfigs': ?switch (identityServiceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterIdentityServiceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ignoreNodeCountChanges': ?ignoreNodeCountChanges,
      'inTransitEncryptionConfig': ?inTransitEncryptionConfig,
      'initialNodeCount': ?initialNodeCount,
      'ipAllocationPolicies': ?switch (ipAllocationPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterIpAllocationPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'labelFingerprint': ?labelFingerprint,
      'location': ?location,
      'loggingConfigs': ?switch (loggingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterLoggingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'loggingService': ?loggingService,
      'maintenancePolicies': ?switch (maintenancePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterMaintenancePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'managedMachineLearningDiagnosticsConfigs':
          ?switch (managedMachineLearningDiagnosticsConfigs) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetClusterManagedMachineLearningDiagnosticsConfig,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'managedOpentelemetryConfigs': ?switch (managedOpentelemetryConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterManagedOpentelemetryConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'masterAuthorizedNetworksConfigs':
          ?switch (masterAuthorizedNetworksConfigs) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetClusterMasterAuthorizedNetworksConfig,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'masterAuths': ?switch (masterAuths) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterMasterAuth, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'masterVersion': ?masterVersion,
      'meshCertificates': ?switch (meshCertificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterMeshCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'minMasterVersion': ?minMasterVersion,
      'monitoringConfigs': ?switch (monitoringConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterMonitoringConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'monitoringService': ?monitoringService,
      'name': ?name,
      'network': ?network,
      'networkPerformanceConfigs': ?switch (networkPerformanceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterNetworkPerformanceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'networkPolicies': ?switch (networkPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterNetworkPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'networkingMode': ?networkingMode,
      'nodeConfigs': ?switch (nodeConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterNodeConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'nodeCreationConfigs': ?switch (nodeCreationConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterNodeCreationConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nodeLocations': ?nodeLocations,
      'nodePoolAutoConfigs': ?switch (nodePoolAutoConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterNodePoolAutoConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nodePoolDefaults': ?switch (nodePoolDefaults) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterNodePoolDefault,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nodePools': ?switch (nodePools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterNodePool, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'nodeVersion': ?nodeVersion,
      'notificationConfigs': ?switch (notificationConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterNotificationConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'operation': ?operation,
      'podAutoscalings': ?switch (podAutoscalings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterPodAutoscaling,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'podSecurityPolicyConfigs': ?switch (podSecurityPolicyConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterPodSecurityPolicyConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateClusterConfigs': ?switch (privateClusterConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterPrivateClusterConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateIpv6GoogleAccess': ?privateIpv6GoogleAccess,
      'project': ?project,
      'protectConfigs': ?switch (protectConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterProtectConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pulumiLabels': ?pulumiLabels,
      'rbacBindingConfigs': ?switch (rbacBindingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterRbacBindingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'releaseChannels': ?switch (releaseChannels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterReleaseChannel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'removeDefaultNodePool': ?removeDefaultNodePool,
      'resourceLabels': ?resourceLabels,
      'resourceUsageExportConfigs': ?switch (resourceUsageExportConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterResourceUsageExportConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'rollbackSafeUpgrades': ?switch (rollbackSafeUpgrades) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterRollbackSafeUpgrade,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scheduleUpgradeConfigs': ?switch (scheduleUpgradeConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterScheduleUpgradeConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'secretManagerConfigs': ?switch (secretManagerConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterSecretManagerConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'secretSyncConfigs': ?switch (secretSyncConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterSecretSyncConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'securityPostureConfigs': ?switch (securityPostureConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterSecurityPostureConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'selfLink': ?selfLink,
      'serviceExternalIpsConfigs': ?switch (serviceExternalIpsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterServiceExternalIpsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'servicesIpv4Cidr': ?servicesIpv4Cidr,
      'skipNodePoolRefresh': ?skipNodePoolRefresh,
      'subnetwork': ?subnetwork,
      'tpuConfigs': ?switch (tpuConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterTpuConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tpuIpv4CidrBlock': ?tpuIpv4CidrBlock,
      'userManagedKeysConfigs': ?switch (userManagedKeysConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterUserManagedKeysConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'verticalPodAutoscalings': ?switch (verticalPodAutoscalings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterVerticalPodAutoscaling,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'workloadAltsConfigs': ?switch (workloadAltsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterWorkloadAltsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'workloadIdentityConfigs': ?switch (workloadIdentityConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterWorkloadIdentityConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonsConfigs: pulumi.decodeOptional(
        map['addonsConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterAddonsConfig.fromMap),
      ),
      allowNetAdmin: pulumi.decodeOptional(
        map['allowNetAdmin'],
        pulumi.decodeBool,
      ),
      anonymousAuthenticationConfigs: pulumi.decodeOptional(
        map['anonymousAuthenticationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterAnonymousAuthenticationConfig.fromMap,
        ),
      ),
      authenticatorGroupsConfigs: pulumi.decodeOptional(
        map['authenticatorGroupsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterAuthenticatorGroupsConfig.fromMap,
        ),
      ),
      autopilotClusterPolicyConfigs: pulumi.decodeOptional(
        map['autopilotClusterPolicyConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterAutopilotClusterPolicyConfig.fromMap,
        ),
      ),
      autopilotPrivilegedAdmissions: pulumi.decodeOptional(
        map['autopilotPrivilegedAdmissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      binaryAuthorizations: pulumi.decodeOptional(
        map['binaryAuthorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterBinaryAuthorization.fromMap,
        ),
      ),
      clusterAutoscalings: pulumi.decodeOptional(
        map['clusterAutoscalings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterClusterAutoscaling.fromMap,
        ),
      ),
      clusterIpv4Cidr: pulumi.decodeOptional(
        map['clusterIpv4Cidr'],
        pulumi.decodeString,
      ),
      clusterTelemetries: pulumi.decodeOptional(
        map['clusterTelemetries'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterClusterTelemetry.fromMap),
      ),
      confidentialNodes: pulumi.decodeOptional(
        map['confidentialNodes'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterConfidentialNode.fromMap),
      ),
      controlPlaneEndpointsConfigs: pulumi.decodeOptional(
        map['controlPlaneEndpointsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterControlPlaneEndpointsConfig.fromMap,
        ),
      ),
      costManagementConfigs: pulumi.decodeOptional(
        map['costManagementConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterCostManagementConfig.fromMap,
        ),
      ),
      databaseEncryptions: pulumi.decodeOptional(
        map['databaseEncryptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterDatabaseEncryption.fromMap,
        ),
      ),
      datapathProvider: pulumi.decodeOptional(
        map['datapathProvider'],
        pulumi.decodeString,
      ),
      dataplaneOptimizationMode: pulumi.decodeOptional(
        map['dataplaneOptimizationMode'],
        pulumi.decodeString,
      ),
      defaultMaxPodsPerNode: pulumi.decodeOptional(
        map['defaultMaxPodsPerNode'],
        pulumi.decodeInt,
      ),
      defaultSnatStatuses: pulumi.decodeOptional(
        map['defaultSnatStatuses'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterDefaultSnatStatus.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      desiredEmulatedVersion: pulumi.decodeOptional(
        map['desiredEmulatedVersion'],
        pulumi.decodeString,
      ),
      disableL4LbFirewallReconciliation: pulumi.decodeOptional(
        map['disableL4LbFirewallReconciliation'],
        pulumi.decodeBool,
      ),
      dnsConfigs: pulumi.decodeOptional(
        map['dnsConfigs'],
        (value) => pulumi.decodeObjectList(value, GetClusterDnsConfig.fromMap),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      emulatedVersion: pulumi.decodeOptional(
        map['emulatedVersion'],
        pulumi.decodeString,
      ),
      enableAutopilot: pulumi.decodeOptional(
        map['enableAutopilot'],
        pulumi.decodeBool,
      ),
      enableCiliumClusterwideNetworkPolicy: pulumi.decodeOptional(
        map['enableCiliumClusterwideNetworkPolicy'],
        pulumi.decodeBool,
      ),
      enableFqdnNetworkPolicy: pulumi.decodeOptional(
        map['enableFqdnNetworkPolicy'],
        pulumi.decodeBool,
      ),
      enableIntranodeVisibility: pulumi.decodeOptional(
        map['enableIntranodeVisibility'],
        pulumi.decodeBool,
      ),
      enableK8sBetaApis: pulumi.decodeOptional(
        map['enableK8sBetaApis'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterEnableK8sBetaApi.fromMap),
      ),
      enableKubernetesAlpha: pulumi.decodeOptional(
        map['enableKubernetesAlpha'],
        pulumi.decodeBool,
      ),
      enableL4IlbSubsetting: pulumi.decodeOptional(
        map['enableL4IlbSubsetting'],
        pulumi.decodeBool,
      ),
      enableLegacyAbac: pulumi.decodeOptional(
        map['enableLegacyAbac'],
        pulumi.decodeBool,
      ),
      enableMultiNetworking: pulumi.decodeOptional(
        map['enableMultiNetworking'],
        pulumi.decodeBool,
      ),
      enableShieldedNodes: pulumi.decodeOptional(
        map['enableShieldedNodes'],
        pulumi.decodeBool,
      ),
      enableTpu: pulumi.decodeOptional(map['enableTpu'], pulumi.decodeBool),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      enterpriseConfigs: pulumi.decodeOptional(
        map['enterpriseConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterEnterpriseConfig.fromMap),
      ),
      fleets: pulumi.decodeOptional(
        map['fleets'],
        (value) => pulumi.decodeObjectList(value, GetClusterFleet.fromMap),
      ),
      gatewayApiConfigs: pulumi.decodeOptional(
        map['gatewayApiConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterGatewayApiConfig.fromMap),
      ),
      gkeAutoUpgradeConfigs: pulumi.decodeOptional(
        map['gkeAutoUpgradeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterGkeAutoUpgradeConfig.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityServiceConfigs: pulumi.decodeOptional(
        map['identityServiceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterIdentityServiceConfig.fromMap,
        ),
      ),
      ignoreNodeCountChanges: pulumi.decodeOptional(
        map['ignoreNodeCountChanges'],
        pulumi.decodeBool,
      ),
      inTransitEncryptionConfig: pulumi.decodeOptional(
        map['inTransitEncryptionConfig'],
        pulumi.decodeString,
      ),
      initialNodeCount: pulumi.decodeOptional(
        map['initialNodeCount'],
        pulumi.decodeInt,
      ),
      ipAllocationPolicies: pulumi.decodeOptional(
        map['ipAllocationPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterIpAllocationPolicy.fromMap,
        ),
      ),
      labelFingerprint: pulumi.decodeOptional(
        map['labelFingerprint'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      loggingConfigs: pulumi.decodeOptional(
        map['loggingConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterLoggingConfig.fromMap),
      ),
      loggingService: pulumi.decodeOptional(
        map['loggingService'],
        pulumi.decodeString,
      ),
      maintenancePolicies: pulumi.decodeOptional(
        map['maintenancePolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterMaintenancePolicy.fromMap),
      ),
      managedMachineLearningDiagnosticsConfigs: pulumi.decodeOptional(
        map['managedMachineLearningDiagnosticsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterManagedMachineLearningDiagnosticsConfig.fromMap,
        ),
      ),
      managedOpentelemetryConfigs: pulumi.decodeOptional(
        map['managedOpentelemetryConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterManagedOpentelemetryConfig.fromMap,
        ),
      ),
      masterAuthorizedNetworksConfigs: pulumi.decodeOptional(
        map['masterAuthorizedNetworksConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMasterAuthorizedNetworksConfig.fromMap,
        ),
      ),
      masterAuths: pulumi.decodeOptional(
        map['masterAuths'],
        (value) => pulumi.decodeObjectList(value, GetClusterMasterAuth.fromMap),
      ),
      masterVersion: pulumi.decodeOptional(
        map['masterVersion'],
        pulumi.decodeString,
      ),
      meshCertificates: pulumi.decodeOptional(
        map['meshCertificates'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterMeshCertificate.fromMap),
      ),
      minMasterVersion: pulumi.decodeOptional(
        map['minMasterVersion'],
        pulumi.decodeString,
      ),
      monitoringConfigs: pulumi.decodeOptional(
        map['monitoringConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterMonitoringConfig.fromMap),
      ),
      monitoringService: pulumi.decodeOptional(
        map['monitoringService'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      networkPerformanceConfigs: pulumi.decodeOptional(
        map['networkPerformanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNetworkPerformanceConfig.fromMap,
        ),
      ),
      networkPolicies: pulumi.decodeOptional(
        map['networkPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterNetworkPolicy.fromMap),
      ),
      networkingMode: pulumi.decodeOptional(
        map['networkingMode'],
        pulumi.decodeString,
      ),
      nodeConfigs: pulumi.decodeOptional(
        map['nodeConfigs'],
        (value) => pulumi.decodeObjectList(value, GetClusterNodeConfig.fromMap),
      ),
      nodeCreationConfigs: pulumi.decodeOptional(
        map['nodeCreationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeCreationConfig.fromMap,
        ),
      ),
      nodeLocations: pulumi.decodeOptional(
        map['nodeLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nodePoolAutoConfigs: pulumi.decodeOptional(
        map['nodePoolAutoConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolAutoConfig.fromMap,
        ),
      ),
      nodePoolDefaults: pulumi.decodeOptional(
        map['nodePoolDefaults'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterNodePoolDefault.fromMap),
      ),
      nodePools: pulumi.decodeOptional(
        map['nodePools'],
        (value) => pulumi.decodeObjectList(value, GetClusterNodePool.fromMap),
      ),
      nodeVersion: pulumi.decodeOptional(
        map['nodeVersion'],
        pulumi.decodeString,
      ),
      notificationConfigs: pulumi.decodeOptional(
        map['notificationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNotificationConfig.fromMap,
        ),
      ),
      operation: pulumi.decodeOptional(map['operation'], pulumi.decodeString),
      podAutoscalings: pulumi.decodeOptional(
        map['podAutoscalings'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterPodAutoscaling.fromMap),
      ),
      podSecurityPolicyConfigs: pulumi.decodeOptional(
        map['podSecurityPolicyConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterPodSecurityPolicyConfig.fromMap,
        ),
      ),
      privateClusterConfigs: pulumi.decodeOptional(
        map['privateClusterConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterPrivateClusterConfig.fromMap,
        ),
      ),
      privateIpv6GoogleAccess: pulumi.decodeOptional(
        map['privateIpv6GoogleAccess'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      protectConfigs: pulumi.decodeOptional(
        map['protectConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterProtectConfig.fromMap),
      ),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      rbacBindingConfigs: pulumi.decodeOptional(
        map['rbacBindingConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterRbacBindingConfig.fromMap),
      ),
      releaseChannels: pulumi.decodeOptional(
        map['releaseChannels'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterReleaseChannel.fromMap),
      ),
      removeDefaultNodePool: pulumi.decodeOptional(
        map['removeDefaultNodePool'],
        pulumi.decodeBool,
      ),
      resourceLabels: pulumi.decodeOptional(
        map['resourceLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceUsageExportConfigs: pulumi.decodeOptional(
        map['resourceUsageExportConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterResourceUsageExportConfig.fromMap,
        ),
      ),
      rollbackSafeUpgrades: pulumi.decodeOptional(
        map['rollbackSafeUpgrades'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterRollbackSafeUpgrade.fromMap,
        ),
      ),
      scheduleUpgradeConfigs: pulumi.decodeOptional(
        map['scheduleUpgradeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterScheduleUpgradeConfig.fromMap,
        ),
      ),
      secretManagerConfigs: pulumi.decodeOptional(
        map['secretManagerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterSecretManagerConfig.fromMap,
        ),
      ),
      secretSyncConfigs: pulumi.decodeOptional(
        map['secretSyncConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterSecretSyncConfig.fromMap),
      ),
      securityPostureConfigs: pulumi.decodeOptional(
        map['securityPostureConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterSecurityPostureConfig.fromMap,
        ),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serviceExternalIpsConfigs: pulumi.decodeOptional(
        map['serviceExternalIpsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterServiceExternalIpsConfig.fromMap,
        ),
      ),
      servicesIpv4Cidr: pulumi.decodeOptional(
        map['servicesIpv4Cidr'],
        pulumi.decodeString,
      ),
      skipNodePoolRefresh: pulumi.decodeOptional(
        map['skipNodePoolRefresh'],
        pulumi.decodeBool,
      ),
      subnetwork: pulumi.decodeOptional(map['subnetwork'], pulumi.decodeString),
      tpuConfigs: pulumi.decodeOptional(
        map['tpuConfigs'],
        (value) => pulumi.decodeObjectList(value, GetClusterTpuConfig.fromMap),
      ),
      tpuIpv4CidrBlock: pulumi.decodeOptional(
        map['tpuIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      userManagedKeysConfigs: pulumi.decodeOptional(
        map['userManagedKeysConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterUserManagedKeysConfig.fromMap,
        ),
      ),
      verticalPodAutoscalings: pulumi.decodeOptional(
        map['verticalPodAutoscalings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVerticalPodAutoscaling.fromMap,
        ),
      ),
      workloadAltsConfigs: pulumi.decodeOptional(
        map['workloadAltsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterWorkloadAltsConfig.fromMap,
        ),
      ),
      workloadIdentityConfigs: pulumi.decodeOptional(
        map['workloadIdentityConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterWorkloadIdentityConfig.fromMap,
        ),
      ),
    );
  }
}
