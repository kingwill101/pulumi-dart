// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_settings.dart';
import 'container_service_linux_profile.dart';
import 'container_service_network_profile.dart';
import 'extended_location.dart';
import 'managed_cluster_aadprofile.dart';
import 'managed_cluster_addon_profile.dart';
import 'managed_cluster_agent_pool_profile.dart';
import 'managed_cluster_aitoolchain_operator_profile.dart';
import 'managed_cluster_apiserver_access_profile.dart';
import 'managed_cluster_auto_upgrade_profile.dart';
import 'managed_cluster_azure_monitor_profile.dart';
import 'managed_cluster_bootstrap_profile.dart';
import 'managed_cluster_httpproxy_config.dart';
import 'managed_cluster_identity.dart';
import 'managed_cluster_ingress_profile.dart';
import 'managed_cluster_metrics_profile.dart';
import 'managed_cluster_node_provisioning_profile.dart';
import 'managed_cluster_node_resource_group_profile.dart';
import 'managed_cluster_oidcissuer_profile.dart';
import 'managed_cluster_pod_identity_profile.dart';
import 'managed_cluster_properties_auto_scaler_profile.dart';
import 'managed_cluster_security_profile.dart';
import 'managed_cluster_service_principal_profile.dart';
import 'managed_cluster_sku.dart';
import 'managed_cluster_storage_profile.dart';
import 'managed_cluster_windows_profile.dart';
import 'managed_cluster_workload_auto_scaler_profile.dart';
import 'private_link_resource.dart';
import 'service_mesh_profile.dart';
import 'user_assigned_identity.dart';

/// {@template pulumi_containerservice_managed_cluster_args_doc}
/// The set of arguments for ManagedCluster.
/// {@endtemplate}
/// {@macro pulumi_containerservice_managed_cluster_args_doc}
class const ManagedClusterArgs({
  /// The Azure Active Directory configuration.
  final pulumi.Input<ManagedClusterAADProfile?>? aadProfile,

  /// The profile of managed cluster add-on.
  final pulumi.Input<Map<String, ManagedClusterAddonProfile>?>? addonProfiles,

  /// The agent pool properties.
  final pulumi.Input<List<ManagedClusterAgentPoolProfile>?>? agentPoolProfiles,

  /// AI toolchain operator settings that apply to the whole cluster.
  final pulumi.Input<ManagedClusterAIToolchainOperatorProfile?>?
  aiToolchainOperatorProfile,

  /// The access profile for managed cluster API server.
  final pulumi.Input<ManagedClusterAPIServerAccessProfile?>?
  apiServerAccessProfile,

  /// Parameters to be applied to the cluster-autoscaler when enabled
  final pulumi.Input<ManagedClusterPropertiesAutoScalerProfile?>?
  autoScalerProfile,

  /// The auto upgrade configuration.
  final pulumi.Input<ManagedClusterAutoUpgradeProfile?>? autoUpgradeProfile,

  /// Azure Monitor addon profiles for monitoring the managed cluster.
  final pulumi.Input<ManagedClusterAzureMonitorProfile?>? azureMonitorProfile,

  /// Profile of the cluster bootstrap configuration.
  final pulumi.Input<ManagedClusterBootstrapProfile?>? bootstrapProfile,

  /// If local accounts should be disabled on the Managed Cluster. If set to true, getting static credentials will be disabled for this cluster. This must only be used on Managed Clusters that are AAD enabled. For more details see [disable local accounts](https://docs.microsoft.com/azure/aks/managed-aad#disable-local-accounts-preview).
  final pulumi.Input<bool?>? disableLocalAccounts,

  /// The Resource ID of the disk encryption set to use for enabling encryption at rest. This is of the form: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Compute/diskEncryptionSets/{encryptionSetName}'
  final pulumi.Input<String?>? diskEncryptionSetID,

  /// The DNS prefix of the Managed Cluster. This cannot be updated once the Managed Cluster has been created.
  final pulumi.Input<String?>? dnsPrefix,

  /// Whether to enable Kubernetes Role-Based Access Control.
  final pulumi.Input<bool?>? enableRBAC,

  /// The extended location of the Virtual Machine.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The FQDN subdomain of the private cluster with custom private dns zone. This cannot be updated once the Managed Cluster has been created.
  final pulumi.Input<String?>? fqdnSubdomain,

  /// Configurations for provisioning the cluster with HTTP proxy servers.
  final pulumi.Input<ManagedClusterHTTPProxyConfig?>? httpProxyConfig,

  /// The identity of the managed cluster, if configured.
  final pulumi.Input<ManagedClusterIdentity?>? identity,

  /// The user identity associated with the managed cluster. This identity will be used by the kubelet. Only one user assigned identity is allowed. The only accepted key is "kubeletidentity", with value of "resourceId": "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.ManagedIdentity/userAssignedIdentities/{identityName}".
  final pulumi.Input<Map<String, UserAssignedIdentity>?>? identityProfile,

  /// Ingress profile for the managed cluster.
  final pulumi.Input<ManagedClusterIngressProfile?>? ingressProfile,

  /// This is primarily used to expose different UI experiences in the portal for different kinds
  final pulumi.Input<String?>? kind,

  /// The version of Kubernetes specified by the user. Both patch version &lt;major.minor.patch&gt; (e.g. 1.20.13) and &lt;major.minor&gt; (e.g. 1.20) are supported. When &lt;major.minor&gt; is specified, the latest supported GA patch version is chosen automatically. Updating the cluster with the same &lt;major.minor&gt; once it has been created (e.g. 1.14.x -&gt; 1.14) will not trigger an upgrade, even if a newer patch version is available. When you upgrade a supported AKS cluster, Kubernetes minor versions cannot be skipped. All upgrades must be performed sequentially by major version number. For example, upgrades between 1.14.x -&gt; 1.15.x or 1.15.x -&gt; 1.16.x are allowed, however 1.14.x -&gt; 1.16.x is not allowed. See [upgrading an AKS cluster](https://docs.microsoft.com/azure/aks/upgrade-cluster) for more details.
  final pulumi.Input<String?>? kubernetesVersion,

  /// The profile for Linux VMs in the Managed Cluster.
  final pulumi.Input<ContainerServiceLinuxProfile?>? linuxProfile,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Optional cluster metrics configuration.
  final pulumi.Input<ManagedClusterMetricsProfile?>? metricsProfile,

  /// The network configuration profile.
  final pulumi.Input<ContainerServiceNetworkProfile?>? networkProfile,

  /// Node provisioning settings that apply to the whole cluster.
  final pulumi.Input<ManagedClusterNodeProvisioningProfile?>?
  nodeProvisioningProfile,

  /// The name of the resource group containing agent pool nodes.
  final pulumi.Input<String?>? nodeResourceGroup,

  /// Profile of the node resource group configuration.
  final pulumi.Input<ManagedClusterNodeResourceGroupProfile?>?
  nodeResourceGroupProfile,

  /// The OIDC issuer profile of the Managed Cluster.
  final pulumi.Input<ManagedClusterOIDCIssuerProfile?>? oidcIssuerProfile,

  /// The pod identity profile of the Managed Cluster. See [use AAD pod identity](https://docs.microsoft.com/azure/aks/use-azure-ad-pod-identity) for more details on AAD pod identity integration.
  final pulumi.Input<ManagedClusterPodIdentityProfile?>? podIdentityProfile,

  /// Private link resources associated with the cluster.
  final pulumi.Input<List<PrivateLinkResource>?>? privateLinkResources,

  /// PublicNetworkAccess of the managedCluster. Allow or deny public network access for AKS
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  final pulumi.Input<String?>? resourceName,

  /// Security profile for the managed cluster.
  final pulumi.Input<ManagedClusterSecurityProfile?>? securityProfile,

  /// Service mesh profile for a managed cluster.
  final pulumi.Input<ServiceMeshProfile?>? serviceMeshProfile,

  /// Information about a service principal identity for the cluster to use for manipulating Azure APIs.
  final pulumi.Input<ManagedClusterServicePrincipalProfile?>?
  servicePrincipalProfile,

  /// The managed cluster SKU.
  final pulumi.Input<ManagedClusterSKU?>? sku,

  /// Storage profile for the managed cluster.
  final pulumi.Input<ManagedClusterStorageProfile?>? storageProfile,

  /// The support plan for the Managed Cluster. If unspecified, the default is 'KubernetesOfficial'.
  final pulumi.Input<dynamic>? supportPlan,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Settings for upgrading a cluster.
  final pulumi.Input<ClusterUpgradeSettings?>? upgradeSettings,

  /// The profile for Windows VMs in the Managed Cluster.
  final pulumi.Input<ManagedClusterWindowsProfile?>? windowsProfile,

  /// Workload Auto-scaler profile for the managed cluster.
  final pulumi.Input<ManagedClusterWorkloadAutoScalerProfile?>?
  workloadAutoScalerProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterAADProfile,
            Map<String, dynamic>
          >(aadProfile, (value) => value.toMap()),
      'addonProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ManagedClusterAddonProfile>,
            Map<String, Map<String, dynamic>>
          >(
            addonProfiles,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ManagedClusterAddonProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'agentPoolProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedClusterAgentPoolProfile>,
            List<Map<String, dynamic>>
          >(
            agentPoolProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedClusterAgentPoolProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'aiToolchainOperatorProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterAIToolchainOperatorProfile,
            Map<String, dynamic>
          >(aiToolchainOperatorProfile, (value) => value.toMap()),
      'apiServerAccessProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterAPIServerAccessProfile,
            Map<String, dynamic>
          >(apiServerAccessProfile, (value) => value.toMap()),
      'autoScalerProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterPropertiesAutoScalerProfile,
            Map<String, dynamic>
          >(autoScalerProfile, (value) => value.toMap()),
      'autoUpgradeProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterAutoUpgradeProfile,
            Map<String, dynamic>
          >(autoUpgradeProfile, (value) => value.toMap()),
      'azureMonitorProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterAzureMonitorProfile,
            Map<String, dynamic>
          >(azureMonitorProfile, (value) => value.toMap()),
      'bootstrapProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterBootstrapProfile,
            Map<String, dynamic>
          >(bootstrapProfile, (value) => value.toMap()),
      'disableLocalAccounts': ?disableLocalAccounts,
      'diskEncryptionSetID': ?diskEncryptionSetID,
      'dnsPrefix': ?dnsPrefix,
      'enableRBAC': ?enableRBAC,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'fqdnSubdomain': ?fqdnSubdomain,
      'httpProxyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterHTTPProxyConfig,
            Map<String, dynamic>
          >(httpProxyConfig, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'identityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, UserAssignedIdentity>,
            Map<String, Map<String, dynamic>>
          >(
            identityProfile,
            (value) =>
                pulumi.Input.encodeMapValues<
                  UserAssignedIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ingressProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterIngressProfile,
            Map<String, dynamic>
          >(ingressProfile, (value) => value.toMap()),
      'kind': ?kind,
      'kubernetesVersion': ?kubernetesVersion,
      'linuxProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerServiceLinuxProfile,
            Map<String, dynamic>
          >(linuxProfile, (value) => value.toMap()),
      'location': ?location,
      'metricsProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterMetricsProfile,
            Map<String, dynamic>
          >(metricsProfile, (value) => value.toMap()),
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerServiceNetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'nodeProvisioningProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterNodeProvisioningProfile,
            Map<String, dynamic>
          >(nodeProvisioningProfile, (value) => value.toMap()),
      'nodeResourceGroup': ?nodeResourceGroup,
      'nodeResourceGroupProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterNodeResourceGroupProfile,
            Map<String, dynamic>
          >(nodeResourceGroupProfile, (value) => value.toMap()),
      'oidcIssuerProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterOIDCIssuerProfile,
            Map<String, dynamic>
          >(oidcIssuerProfile, (value) => value.toMap()),
      'podIdentityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterPodIdentityProfile,
            Map<String, dynamic>
          >(podIdentityProfile, (value) => value.toMap()),
      'privateLinkResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkResource>,
            List<Map<String, dynamic>>
          >(
            privateLinkResources,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterSecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'serviceMeshProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceMeshProfile,
            Map<String, dynamic>
          >(serviceMeshProfile, (value) => value.toMap()),
      'servicePrincipalProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterServicePrincipalProfile,
            Map<String, dynamic>
          >(servicePrincipalProfile, (value) => value.toMap()),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterSKU,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterStorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'supportPlan': ?supportPlan,
      'tags': ?tags,
      'upgradeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUpgradeSettings,
            Map<String, dynamic>
          >(upgradeSettings, (value) => value.toMap()),
      'windowsProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterWindowsProfile,
            Map<String, dynamic>
          >(windowsProfile, (value) => value.toMap()),
      'workloadAutoScalerProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterWorkloadAutoScalerProfile,
            Map<String, dynamic>
          >(workloadAutoScalerProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadProfile: pulumi.decodeOptionalObjectInput(
        map['aadProfile'],
        ManagedClusterAADProfile.fromMap,
      ),
      addonProfiles: pulumi.decodeOptionalInput(
        map['addonProfiles'],
        (value) =>
            pulumi.decodeObjectMap(value, ManagedClusterAddonProfile.fromMap),
      ),
      agentPoolProfiles: pulumi.decodeOptionalInput(
        map['agentPoolProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedClusterAgentPoolProfile.fromMap,
        ),
      ),
      aiToolchainOperatorProfile: pulumi.decodeOptionalObjectInput(
        map['aiToolchainOperatorProfile'],
        ManagedClusterAIToolchainOperatorProfile.fromMap,
      ),
      apiServerAccessProfile: pulumi.decodeOptionalObjectInput(
        map['apiServerAccessProfile'],
        ManagedClusterAPIServerAccessProfile.fromMap,
      ),
      autoScalerProfile: pulumi.decodeOptionalObjectInput(
        map['autoScalerProfile'],
        ManagedClusterPropertiesAutoScalerProfile.fromMap,
      ),
      autoUpgradeProfile: pulumi.decodeOptionalObjectInput(
        map['autoUpgradeProfile'],
        ManagedClusterAutoUpgradeProfile.fromMap,
      ),
      azureMonitorProfile: pulumi.decodeOptionalObjectInput(
        map['azureMonitorProfile'],
        ManagedClusterAzureMonitorProfile.fromMap,
      ),
      bootstrapProfile: pulumi.decodeOptionalObjectInput(
        map['bootstrapProfile'],
        ManagedClusterBootstrapProfile.fromMap,
      ),
      disableLocalAccounts: pulumi.decodeOptionalInput(
        map['disableLocalAccounts'],
        pulumi.decodeBool,
      ),
      diskEncryptionSetID: pulumi.decodeOptionalInput(
        map['diskEncryptionSetID'],
        pulumi.decodeString,
      ),
      dnsPrefix: pulumi.decodeOptionalInput(
        map['dnsPrefix'],
        pulumi.decodeString,
      ),
      enableRBAC: pulumi.decodeOptionalInput(
        map['enableRBAC'],
        pulumi.decodeBool,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      fqdnSubdomain: pulumi.decodeOptionalInput(
        map['fqdnSubdomain'],
        pulumi.decodeString,
      ),
      httpProxyConfig: pulumi.decodeOptionalObjectInput(
        map['httpProxyConfig'],
        ManagedClusterHTTPProxyConfig.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedClusterIdentity.fromMap,
      ),
      identityProfile: pulumi.decodeOptionalInput(
        map['identityProfile'],
        (value) => pulumi.decodeObjectMap(value, UserAssignedIdentity.fromMap),
      ),
      ingressProfile: pulumi.decodeOptionalObjectInput(
        map['ingressProfile'],
        ManagedClusterIngressProfile.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      kubernetesVersion: pulumi.decodeOptionalInput(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      linuxProfile: pulumi.decodeOptionalObjectInput(
        map['linuxProfile'],
        ContainerServiceLinuxProfile.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metricsProfile: pulumi.decodeOptionalObjectInput(
        map['metricsProfile'],
        ManagedClusterMetricsProfile.fromMap,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        ContainerServiceNetworkProfile.fromMap,
      ),
      nodeProvisioningProfile: pulumi.decodeOptionalObjectInput(
        map['nodeProvisioningProfile'],
        ManagedClusterNodeProvisioningProfile.fromMap,
      ),
      nodeResourceGroup: pulumi.decodeOptionalInput(
        map['nodeResourceGroup'],
        pulumi.decodeString,
      ),
      nodeResourceGroupProfile: pulumi.decodeOptionalObjectInput(
        map['nodeResourceGroupProfile'],
        ManagedClusterNodeResourceGroupProfile.fromMap,
      ),
      oidcIssuerProfile: pulumi.decodeOptionalObjectInput(
        map['oidcIssuerProfile'],
        ManagedClusterOIDCIssuerProfile.fromMap,
      ),
      podIdentityProfile: pulumi.decodeOptionalObjectInput(
        map['podIdentityProfile'],
        ManagedClusterPodIdentityProfile.fromMap,
      ),
      privateLinkResources: pulumi.decodeOptionalInput(
        map['privateLinkResources'],
        (value) => pulumi.decodeObjectList(value, PrivateLinkResource.fromMap),
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        ManagedClusterSecurityProfile.fromMap,
      ),
      serviceMeshProfile: pulumi.decodeOptionalObjectInput(
        map['serviceMeshProfile'],
        ServiceMeshProfile.fromMap,
      ),
      servicePrincipalProfile: pulumi.decodeOptionalObjectInput(
        map['servicePrincipalProfile'],
        ManagedClusterServicePrincipalProfile.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        ManagedClusterSKU.fromMap,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        ManagedClusterStorageProfile.fromMap,
      ),
      supportPlan: pulumi.decodeOptionalInput(
        map['supportPlan'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradeSettings: pulumi.decodeOptionalObjectInput(
        map['upgradeSettings'],
        ClusterUpgradeSettings.fromMap,
      ),
      windowsProfile: pulumi.decodeOptionalObjectInput(
        map['windowsProfile'],
        ManagedClusterWindowsProfile.fromMap,
      ),
      workloadAutoScalerProfile: pulumi.decodeOptionalObjectInput(
        map['workloadAutoScalerProfile'],
        ManagedClusterWorkloadAutoScalerProfile.fromMap,
      ),
    );
  }
}
