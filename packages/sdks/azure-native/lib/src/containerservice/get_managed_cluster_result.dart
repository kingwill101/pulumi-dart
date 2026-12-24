// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_settings_response.dart';
import 'container_service_linux_profile_response.dart';
import 'container_service_network_profile_response.dart';
import 'extended_location_response.dart';
import 'managed_cluster_aadprofile_response.dart';
import 'managed_cluster_addon_profile_response.dart';
import 'managed_cluster_agent_pool_profile_response.dart';
import 'managed_cluster_aitoolchain_operator_profile_response.dart';
import 'managed_cluster_apiserver_access_profile_response.dart';
import 'managed_cluster_auto_upgrade_profile_response.dart';
import 'managed_cluster_azure_monitor_profile_response.dart';
import 'managed_cluster_bootstrap_profile_response.dart';
import 'managed_cluster_httpproxy_config_response.dart';
import 'managed_cluster_identity_response.dart';
import 'managed_cluster_ingress_profile_response.dart';
import 'managed_cluster_metrics_profile_response.dart';
import 'managed_cluster_node_provisioning_profile_response.dart';
import 'managed_cluster_node_resource_group_profile_response.dart';
import 'managed_cluster_oidcissuer_profile_response.dart';
import 'managed_cluster_pod_identity_profile_response.dart';
import 'managed_cluster_properties_response_auto_scaler_profile.dart';
import 'managed_cluster_security_profile_response.dart';
import 'managed_cluster_service_principal_profile_response.dart';
import 'managed_cluster_skuresponse.dart';
import 'managed_cluster_status_response.dart';
import 'managed_cluster_storage_profile_response.dart';
import 'managed_cluster_windows_profile_response.dart';
import 'managed_cluster_workload_auto_scaler_profile_response.dart';
import 'power_state_response.dart';
import 'private_link_resource_response.dart';
import 'service_mesh_profile_response.dart';
import 'system_data_response.dart';
import 'user_assigned_identity_managed_cluster_response.dart';

/// Result data returned by getManagedCluster.
class const GetManagedClusterResult({
  /// The Azure Active Directory configuration.
  final ManagedClusterAADProfileResponse? aadProfile,

  /// The profile of managed cluster add-on.
  final Map<String, ManagedClusterAddonProfileResponse>? addonProfiles,

  /// The agent pool properties.
  final List<ManagedClusterAgentPoolProfileResponse>? agentPoolProfiles,

  /// AI toolchain operator settings that apply to the whole cluster.
  final ManagedClusterAIToolchainOperatorProfileResponse?
  aiToolchainOperatorProfile,

  /// The access profile for managed cluster API server.
  final ManagedClusterAPIServerAccessProfileResponse? apiServerAccessProfile,

  /// Parameters to be applied to the cluster-autoscaler when enabled
  final ManagedClusterPropertiesResponseAutoScalerProfile? autoScalerProfile,

  /// The auto upgrade configuration.
  final ManagedClusterAutoUpgradeProfileResponse? autoUpgradeProfile,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure Monitor addon profiles for monitoring the managed cluster.
  final ManagedClusterAzureMonitorProfileResponse? azureMonitorProfile,

  /// The special FQDN used by the Azure Portal to access the Managed Cluster. This FQDN is for use only by the Azure Portal and should not be used by other clients. The Azure Portal requires certain Cross-Origin Resource Sharing (CORS) headers to be sent in some responses, which Kubernetes APIServer doesn't handle by default. This special FQDN supports CORS, allowing the Azure Portal to function properly.
  final String? azurePortalFQDN,

  /// Profile of the cluster bootstrap configuration.
  final ManagedClusterBootstrapProfileResponse? bootstrapProfile,

  /// The version of Kubernetes the Managed Cluster is running. If kubernetesVersion was a fully specified version &lt;major.minor.patch&gt;, this field will be exactly equal to it. If kubernetesVersion was &lt;major.minor&gt;, this field will contain the full &lt;major.minor.patch&gt; version being used.
  final String? currentKubernetesVersion,

  /// If local accounts should be disabled on the Managed Cluster. If set to true, getting static credentials will be disabled for this cluster. This must only be used on Managed Clusters that are AAD enabled. For more details see [disable local accounts](https://docs.microsoft.com/azure/aks/managed-aad#disable-local-accounts-preview).
  final bool? disableLocalAccounts,

  /// The Resource ID of the disk encryption set to use for enabling encryption at rest. This is of the form: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Compute/diskEncryptionSets/{encryptionSetName}'
  final String? diskEncryptionSetID,

  /// The DNS prefix of the Managed Cluster. This cannot be updated once the Managed Cluster has been created.
  final String? dnsPrefix,

  /// Unique read-only string used to implement optimistic concurrency. The eTag value will change when the resource is updated. Specify an if-match or if-none-match header with the eTag value for a subsequent request to enable optimistic concurrency per the normal eTag convention.
  final String? eTag,

  /// Whether to enable Kubernetes Role-Based Access Control.
  final bool? enableRBAC,

  /// The extended location of the Virtual Machine.
  final ExtendedLocationResponse? extendedLocation,

  /// The FQDN of the master pool.
  final String? fqdn,

  /// The FQDN subdomain of the private cluster with custom private dns zone. This cannot be updated once the Managed Cluster has been created.
  final String? fqdnSubdomain,

  /// Configurations for provisioning the cluster with HTTP proxy servers.
  final ManagedClusterHTTPProxyConfigResponse? httpProxyConfig,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The identity of the managed cluster, if configured.
  final ManagedClusterIdentityResponse? identity,

  /// The user identity associated with the managed cluster. This identity will be used by the kubelet. Only one user assigned identity is allowed. The only accepted key is "kubeletidentity", with value of "resourceId": "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.ManagedIdentity/userAssignedIdentities/{identityName}".
  final Map<String, UserAssignedIdentityManagedClusterResponse>?
  identityProfile,

  /// Ingress profile for the managed cluster.
  final ManagedClusterIngressProfileResponse? ingressProfile,

  /// This is primarily used to expose different UI experiences in the portal for different kinds
  final String? kind,

  /// The version of Kubernetes specified by the user. Both patch version &lt;major.minor.patch&gt; (e.g. 1.20.13) and &lt;major.minor&gt; (e.g. 1.20) are supported. When &lt;major.minor&gt; is specified, the latest supported GA patch version is chosen automatically. Updating the cluster with the same &lt;major.minor&gt; once it has been created (e.g. 1.14.x -&gt; 1.14) will not trigger an upgrade, even if a newer patch version is available. When you upgrade a supported AKS cluster, Kubernetes minor versions cannot be skipped. All upgrades must be performed sequentially by major version number. For example, upgrades between 1.14.x -&gt; 1.15.x or 1.15.x -&gt; 1.16.x are allowed, however 1.14.x -&gt; 1.16.x is not allowed. See [upgrading an AKS cluster](https://docs.microsoft.com/azure/aks/upgrade-cluster) for more details.
  final String? kubernetesVersion,

  /// The profile for Linux VMs in the Managed Cluster.
  final ContainerServiceLinuxProfileResponse? linuxProfile,

  /// The geo-location where the resource lives
  final String? location,

  /// The max number of agent pools for the managed cluster.
  final int? maxAgentPools,

  /// Optional cluster metrics configuration.
  final ManagedClusterMetricsProfileResponse? metricsProfile,

  /// The name of the resource
  final String? name,

  /// The network configuration profile.
  final ContainerServiceNetworkProfileResponse? networkProfile,

  /// Node provisioning settings that apply to the whole cluster.
  final ManagedClusterNodeProvisioningProfileResponse? nodeProvisioningProfile,

  /// The name of the resource group containing agent pool nodes.
  final String? nodeResourceGroup,

  /// Profile of the node resource group configuration.
  final ManagedClusterNodeResourceGroupProfileResponse?
  nodeResourceGroupProfile,

  /// The OIDC issuer profile of the Managed Cluster.
  final ManagedClusterOIDCIssuerProfileResponse? oidcIssuerProfile,

  /// The pod identity profile of the Managed Cluster. See [use AAD pod identity](https://docs.microsoft.com/azure/aks/use-azure-ad-pod-identity) for more details on AAD pod identity integration.
  final ManagedClusterPodIdentityProfileResponse? podIdentityProfile,

  /// The Power State of the cluster.
  final PowerStateResponse? powerState,

  /// The FQDN of private cluster.
  final String? privateFQDN,

  /// Private link resources associated with the cluster.
  final List<PrivateLinkResourceResponse>? privateLinkResources,

  /// The current provisioning state.
  final String? provisioningState,

  /// PublicNetworkAccess of the managedCluster. Allow or deny public network access for AKS
  final String? publicNetworkAccess,

  /// The resourceUID uniquely identifies ManagedClusters that reuse ARM ResourceIds (i.e: create, delete, create sequence)
  final String? resourceUID,

  /// Security profile for the managed cluster.
  final ManagedClusterSecurityProfileResponse? securityProfile,

  /// Service mesh profile for a managed cluster.
  final ServiceMeshProfileResponse? serviceMeshProfile,

  /// Information about a service principal identity for the cluster to use for manipulating Azure APIs.
  final ManagedClusterServicePrincipalProfileResponse? servicePrincipalProfile,

  /// The managed cluster SKU.
  final ManagedClusterSKUResponse? sku,

  /// Contains read-only information about the Managed Cluster.
  final ManagedClusterStatusResponse? status,

  /// Storage profile for the managed cluster.
  final ManagedClusterStorageProfileResponse? storageProfile,

  /// The support plan for the Managed Cluster. If unspecified, the default is 'KubernetesOfficial'.
  final String? supportPlan,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Settings for upgrading a cluster.
  final ClusterUpgradeSettingsResponse? upgradeSettings,

  /// The profile for Windows VMs in the Managed Cluster.
  final ManagedClusterWindowsProfileResponse? windowsProfile,

  /// Workload Auto-scaler profile for the managed cluster.
  final ManagedClusterWorkloadAutoScalerProfileResponse?
  workloadAutoScalerProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadProfile': ?aadProfile?.toMap(),
      'addonProfiles': ?switch (addonProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            ManagedClusterAddonProfileResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'agentPoolProfiles': ?switch (agentPoolProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ManagedClusterAgentPoolProfileResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'aiToolchainOperatorProfile': ?aiToolchainOperatorProfile?.toMap(),
      'apiServerAccessProfile': ?apiServerAccessProfile?.toMap(),
      'autoScalerProfile': ?autoScalerProfile?.toMap(),
      'autoUpgradeProfile': ?autoUpgradeProfile?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'azureMonitorProfile': ?azureMonitorProfile?.toMap(),
      'azurePortalFQDN': ?azurePortalFQDN,
      'bootstrapProfile': ?bootstrapProfile?.toMap(),
      'currentKubernetesVersion': ?currentKubernetesVersion,
      'disableLocalAccounts': ?disableLocalAccounts,
      'diskEncryptionSetID': ?diskEncryptionSetID,
      'dnsPrefix': ?dnsPrefix,
      'eTag': ?eTag,
      'enableRBAC': ?enableRBAC,
      'extendedLocation': ?extendedLocation?.toMap(),
      'fqdn': ?fqdn,
      'fqdnSubdomain': ?fqdnSubdomain,
      'httpProxyConfig': ?httpProxyConfig?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'identityProfile': ?switch (identityProfile) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            UserAssignedIdentityManagedClusterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ingressProfile': ?ingressProfile?.toMap(),
      'kind': ?kind,
      'kubernetesVersion': ?kubernetesVersion,
      'linuxProfile': ?linuxProfile?.toMap(),
      'location': ?location,
      'maxAgentPools': ?maxAgentPools,
      'metricsProfile': ?metricsProfile?.toMap(),
      'name': ?name,
      'networkProfile': ?networkProfile?.toMap(),
      'nodeProvisioningProfile': ?nodeProvisioningProfile?.toMap(),
      'nodeResourceGroup': ?nodeResourceGroup,
      'nodeResourceGroupProfile': ?nodeResourceGroupProfile?.toMap(),
      'oidcIssuerProfile': ?oidcIssuerProfile?.toMap(),
      'podIdentityProfile': ?podIdentityProfile?.toMap(),
      'powerState': ?powerState?.toMap(),
      'privateFQDN': ?privateFQDN,
      'privateLinkResources': ?switch (privateLinkResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateLinkResourceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceUID': ?resourceUID,
      'securityProfile': ?securityProfile?.toMap(),
      'serviceMeshProfile': ?serviceMeshProfile?.toMap(),
      'servicePrincipalProfile': ?servicePrincipalProfile?.toMap(),
      'sku': ?sku?.toMap(),
      'status': ?status?.toMap(),
      'storageProfile': ?storageProfile?.toMap(),
      'supportPlan': ?supportPlan,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'upgradeSettings': ?upgradeSettings?.toMap(),
      'windowsProfile': ?windowsProfile?.toMap(),
      'workloadAutoScalerProfile': ?workloadAutoScalerProfile?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadProfile: pulumi.decodeNullableObject(
        map['aadProfile'],
        ManagedClusterAADProfileResponse.fromMap,
      ),
      addonProfiles: pulumi.decodeOptional(
        map['addonProfiles'],
        (value) => pulumi.decodeObjectMap(
          value,
          ManagedClusterAddonProfileResponse.fromMap,
        ),
      ),
      agentPoolProfiles: pulumi.decodeOptional(
        map['agentPoolProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedClusterAgentPoolProfileResponse.fromMap,
        ),
      ),
      aiToolchainOperatorProfile: pulumi.decodeNullableObject(
        map['aiToolchainOperatorProfile'],
        ManagedClusterAIToolchainOperatorProfileResponse.fromMap,
      ),
      apiServerAccessProfile: pulumi.decodeNullableObject(
        map['apiServerAccessProfile'],
        ManagedClusterAPIServerAccessProfileResponse.fromMap,
      ),
      autoScalerProfile: pulumi.decodeNullableObject(
        map['autoScalerProfile'],
        ManagedClusterPropertiesResponseAutoScalerProfile.fromMap,
      ),
      autoUpgradeProfile: pulumi.decodeNullableObject(
        map['autoUpgradeProfile'],
        ManagedClusterAutoUpgradeProfileResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureMonitorProfile: pulumi.decodeNullableObject(
        map['azureMonitorProfile'],
        ManagedClusterAzureMonitorProfileResponse.fromMap,
      ),
      azurePortalFQDN: pulumi.decodeOptional(
        map['azurePortalFQDN'],
        pulumi.decodeString,
      ),
      bootstrapProfile: pulumi.decodeNullableObject(
        map['bootstrapProfile'],
        ManagedClusterBootstrapProfileResponse.fromMap,
      ),
      currentKubernetesVersion: pulumi.decodeOptional(
        map['currentKubernetesVersion'],
        pulumi.decodeString,
      ),
      disableLocalAccounts: pulumi.decodeOptional(
        map['disableLocalAccounts'],
        pulumi.decodeBool,
      ),
      diskEncryptionSetID: pulumi.decodeOptional(
        map['diskEncryptionSetID'],
        pulumi.decodeString,
      ),
      dnsPrefix: pulumi.decodeOptional(map['dnsPrefix'], pulumi.decodeString),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      enableRBAC: pulumi.decodeOptional(map['enableRBAC'], pulumi.decodeBool),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      fqdnSubdomain: pulumi.decodeOptional(
        map['fqdnSubdomain'],
        pulumi.decodeString,
      ),
      httpProxyConfig: pulumi.decodeNullableObject(
        map['httpProxyConfig'],
        ManagedClusterHTTPProxyConfigResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedClusterIdentityResponse.fromMap,
      ),
      identityProfile: pulumi.decodeOptional(
        map['identityProfile'],
        (value) => pulumi.decodeObjectMap(
          value,
          UserAssignedIdentityManagedClusterResponse.fromMap,
        ),
      ),
      ingressProfile: pulumi.decodeNullableObject(
        map['ingressProfile'],
        ManagedClusterIngressProfileResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      kubernetesVersion: pulumi.decodeOptional(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      linuxProfile: pulumi.decodeNullableObject(
        map['linuxProfile'],
        ContainerServiceLinuxProfileResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maxAgentPools: pulumi.decodeOptional(
        map['maxAgentPools'],
        pulumi.decodeInt,
      ),
      metricsProfile: pulumi.decodeNullableObject(
        map['metricsProfile'],
        ManagedClusterMetricsProfileResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeNullableObject(
        map['networkProfile'],
        ContainerServiceNetworkProfileResponse.fromMap,
      ),
      nodeProvisioningProfile: pulumi.decodeNullableObject(
        map['nodeProvisioningProfile'],
        ManagedClusterNodeProvisioningProfileResponse.fromMap,
      ),
      nodeResourceGroup: pulumi.decodeOptional(
        map['nodeResourceGroup'],
        pulumi.decodeString,
      ),
      nodeResourceGroupProfile: pulumi.decodeNullableObject(
        map['nodeResourceGroupProfile'],
        ManagedClusterNodeResourceGroupProfileResponse.fromMap,
      ),
      oidcIssuerProfile: pulumi.decodeNullableObject(
        map['oidcIssuerProfile'],
        ManagedClusterOIDCIssuerProfileResponse.fromMap,
      ),
      podIdentityProfile: pulumi.decodeNullableObject(
        map['podIdentityProfile'],
        ManagedClusterPodIdentityProfileResponse.fromMap,
      ),
      powerState: pulumi.decodeNullableObject(
        map['powerState'],
        PowerStateResponse.fromMap,
      ),
      privateFQDN: pulumi.decodeOptional(
        map['privateFQDN'],
        pulumi.decodeString,
      ),
      privateLinkResources: pulumi.decodeOptional(
        map['privateLinkResources'],
        (value) =>
            pulumi.decodeObjectList(value, PrivateLinkResourceResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceUID: pulumi.decodeOptional(
        map['resourceUID'],
        pulumi.decodeString,
      ),
      securityProfile: pulumi.decodeNullableObject(
        map['securityProfile'],
        ManagedClusterSecurityProfileResponse.fromMap,
      ),
      serviceMeshProfile: pulumi.decodeNullableObject(
        map['serviceMeshProfile'],
        ServiceMeshProfileResponse.fromMap,
      ),
      servicePrincipalProfile: pulumi.decodeNullableObject(
        map['servicePrincipalProfile'],
        ManagedClusterServicePrincipalProfileResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        ManagedClusterSKUResponse.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        ManagedClusterStatusResponse.fromMap,
      ),
      storageProfile: pulumi.decodeNullableObject(
        map['storageProfile'],
        ManagedClusterStorageProfileResponse.fromMap,
      ),
      supportPlan: pulumi.decodeOptional(
        map['supportPlan'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      upgradeSettings: pulumi.decodeNullableObject(
        map['upgradeSettings'],
        ClusterUpgradeSettingsResponse.fromMap,
      ),
      windowsProfile: pulumi.decodeNullableObject(
        map['windowsProfile'],
        ManagedClusterWindowsProfileResponse.fromMap,
      ),
      workloadAutoScalerProfile: pulumi.decodeNullableObject(
        map['workloadAutoScalerProfile'],
        ManagedClusterWorkloadAutoScalerProfileResponse.fromMap,
      ),
    );
  }
}
