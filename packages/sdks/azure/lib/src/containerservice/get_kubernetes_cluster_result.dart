// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_kubernetes_cluster_aci_connector_linux.dart';
import 'get_kubernetes_cluster_agent_pool_profile.dart';
import 'get_kubernetes_cluster_azure_active_directory_role_based_access_control.dart';
import 'get_kubernetes_cluster_bootstrap_profile.dart';
import 'get_kubernetes_cluster_identity.dart';
import 'get_kubernetes_cluster_ingress_application_gateway.dart';
import 'get_kubernetes_cluster_key_management_service.dart';
import 'get_kubernetes_cluster_key_vault_secrets_provider.dart';
import 'get_kubernetes_cluster_kube_admin_config.dart';
import 'get_kubernetes_cluster_kube_config.dart';
import 'get_kubernetes_cluster_kubelet_identity.dart';
import 'get_kubernetes_cluster_linux_profile.dart';
import 'get_kubernetes_cluster_microsoft_defender.dart';
import 'get_kubernetes_cluster_network_profile.dart';
import 'get_kubernetes_cluster_oms_agent.dart';
import 'get_kubernetes_cluster_service_mesh_profile.dart';
import 'get_kubernetes_cluster_service_principal.dart';
import 'get_kubernetes_cluster_storage_profile.dart';
import 'get_kubernetes_cluster_windows_profile.dart';

/// Result data returned by getKubernetesCluster.
class const GetKubernetesClusterResult({
  /// An `aciConnectorLinux` block as documented below.
  final List<GetKubernetesClusterAciConnectorLinux>? aciConnectorLinuxes,

  /// An `agentPoolProfile` block as documented below.
  final List<GetKubernetesClusterAgentPoolProfile>? agentPoolProfiles,

  /// The IP ranges to whitelist for incoming traffic to the primaries.
  final List<String>? apiServerAuthorizedIpRanges,

  /// An `azureActiveDirectoryRoleBasedAccessControl` block as documented below.
  final List<GetKubernetesClusterAzureActiveDirectoryRoleBasedAccessControl>?
  azureActiveDirectoryRoleBasedAccessControls,

  /// Is Azure Policy enabled on this managed Kubernetes Cluster?
  final bool? azurePolicyEnabled,

  /// A `bootstrapProfile` block as documented below.
  final List<GetKubernetesClusterBootstrapProfile>? bootstrapProfiles,

  /// Contains the current version of Kubernetes running on the Cluster.
  final String? currentKubernetesVersion,

  /// The ID of the Disk Encryption Set used for the Nodes and Volumes.
  final String? diskEncryptionSetId,

  /// The DNS Prefix of the managed Kubernetes cluster.
  final String? dnsPrefix,

  /// The FQDN of the Azure Kubernetes Managed Cluster.
  final String? fqdn,

  /// Is HTTP Application Routing enabled for this managed Kubernetes Cluster?
  final bool? httpApplicationRoutingEnabled,

  /// The Zone Name of the HTTP Application Routing.
  final String? httpApplicationRoutingZoneName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as documented below.
  final List<GetKubernetesClusterIdentity>? identities,

  /// An `ingressApplicationGateway` block as documented below.
  final List<GetKubernetesClusterIngressApplicationGateway>?
  ingressApplicationGateways,

  /// A `keyManagementService` block as documented below.
  final List<GetKubernetesClusterKeyManagementService>? keyManagementServices,

  /// A `keyVaultSecretsProvider` block as documented below.
  final List<GetKubernetesClusterKeyVaultSecretsProvider>?
  keyVaultSecretsProviders,

  /// Raw Kubernetes config for the admin account to be used by [kubectl](https://kubernetes.io/docs/reference/kubectl/overview/) and other compatible tools. This is only available when Role Based Access Control with Azure Active Directory is enabled and local accounts are not disabled.
  final String? kubeAdminConfigRaw,

  /// A `kubeAdminConfig` block as defined below. This is only available when Role Based Access Control with Azure Active Directory is enabled and local accounts are not disabled.
  final List<GetKubernetesClusterKubeAdminConfig>? kubeAdminConfigs,

  /// Base64 encoded Kubernetes configuration.
  final String? kubeConfigRaw,

  /// A `kubeConfig` block as defined below.
  final List<GetKubernetesClusterKubeConfig>? kubeConfigs,

  /// A `kubeletIdentity` block as documented below.
  final List<GetKubernetesClusterKubeletIdentity>? kubeletIdentities,

  /// The version of Kubernetes used on the managed Kubernetes Cluster.
  final String? kubernetesVersion,

  /// A `linuxProfile` block as documented below.
  final List<GetKubernetesClusterLinuxProfile>? linuxProfiles,

  /// The Azure Region in which the managed Kubernetes Cluster exists.
  final String? location,

  /// A `microsoftDefender` block as defined below.
  final List<GetKubernetesClusterMicrosoftDefender>? microsoftDefenders,

  /// The name assigned to this pool of agents.
  final String? name,

  /// A `networkProfile` block as documented below.
  final List<GetKubernetesClusterNetworkProfile>? networkProfiles,

  /// Auto-generated Resource Group containing AKS Cluster resources.
  final String? nodeResourceGroup,

  /// The ID of the Resource Group containing the resources for this Managed Kubernetes Cluster.
  final String? nodeResourceGroupId,

  /// Whether or not the OIDC feature is enabled or disabled.
  final bool? oidcIssuerEnabled,

  /// The OIDC issuer URL that is associated with the cluster.
  final String? oidcIssuerUrl,

  /// An `omsAgent` block as documented below.
  final List<GetKubernetesClusterOmsAgent>? omsAgents,

  /// Is Open Service Mesh enabled for this managed Kubernetes Cluster?
  final bool? openServiceMeshEnabled,

  /// If the cluster has the Kubernetes API only exposed on internal IP addresses.
  final bool? privateClusterEnabled,

  /// The FQDN of this Kubernetes Cluster when private link has been enabled. This name is only resolvable inside the Virtual Network where the Azure Kubernetes Service is located
  final String? privateFqdn,
  final String? resourceGroupName,

  /// Is Role Based Access Control enabled for this managed Kubernetes Cluster?
  final bool? roleBasedAccessControlEnabled,
  final List<GetKubernetesClusterServiceMeshProfile>? serviceMeshProfiles,

  /// A `servicePrincipal` block as documented below.
  final List<GetKubernetesClusterServicePrincipal>? servicePrincipals,

  /// A `storageProfile` block as documented below.
  final List<GetKubernetesClusterStorageProfile>? storageProfiles,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// A `windowsProfile` block as documented below.
  final List<GetKubernetesClusterWindowsProfile>? windowsProfiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aciConnectorLinuxes': ?switch (aciConnectorLinuxes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterAciConnectorLinux,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'agentPoolProfiles': ?switch (agentPoolProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterAgentPoolProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'apiServerAuthorizedIpRanges': ?apiServerAuthorizedIpRanges,
      'azureActiveDirectoryRoleBasedAccessControls':
          ?switch (azureActiveDirectoryRoleBasedAccessControls) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetKubernetesClusterAzureActiveDirectoryRoleBasedAccessControl,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'azurePolicyEnabled': ?azurePolicyEnabled,
      'bootstrapProfiles': ?switch (bootstrapProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterBootstrapProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'currentKubernetesVersion': ?currentKubernetesVersion,
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'dnsPrefix': ?dnsPrefix,
      'fqdn': ?fqdn,
      'httpApplicationRoutingEnabled': ?httpApplicationRoutingEnabled,
      'httpApplicationRoutingZoneName': ?httpApplicationRoutingZoneName,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ingressApplicationGateways': ?switch (ingressApplicationGateways) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterIngressApplicationGateway,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'keyManagementServices': ?switch (keyManagementServices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterKeyManagementService,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'keyVaultSecretsProviders': ?switch (keyVaultSecretsProviders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterKeyVaultSecretsProvider,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kubeAdminConfigRaw': ?kubeAdminConfigRaw,
      'kubeAdminConfigs': ?switch (kubeAdminConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterKubeAdminConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kubeConfigRaw': ?kubeConfigRaw,
      'kubeConfigs': ?switch (kubeConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterKubeConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kubeletIdentities': ?switch (kubeletIdentities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterKubeletIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kubernetesVersion': ?kubernetesVersion,
      'linuxProfiles': ?switch (linuxProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterLinuxProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'microsoftDefenders': ?switch (microsoftDefenders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterMicrosoftDefender,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'networkProfiles': ?switch (networkProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterNetworkProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nodeResourceGroup': ?nodeResourceGroup,
      'nodeResourceGroupId': ?nodeResourceGroupId,
      'oidcIssuerEnabled': ?oidcIssuerEnabled,
      'oidcIssuerUrl': ?oidcIssuerUrl,
      'omsAgents': ?switch (omsAgents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterOmsAgent,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'openServiceMeshEnabled': ?openServiceMeshEnabled,
      'privateClusterEnabled': ?privateClusterEnabled,
      'privateFqdn': ?privateFqdn,
      'resourceGroupName': ?resourceGroupName,
      'roleBasedAccessControlEnabled': ?roleBasedAccessControlEnabled,
      'serviceMeshProfiles': ?switch (serviceMeshProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterServiceMeshProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'servicePrincipals': ?switch (servicePrincipals) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterServicePrincipal,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'storageProfiles': ?switch (storageProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterStorageProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'windowsProfiles': ?switch (windowsProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetKubernetesClusterWindowsProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aciConnectorLinuxes: pulumi.decodeOptional(
        map['aciConnectorLinuxes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterAciConnectorLinux.fromMap,
        ),
      ),
      agentPoolProfiles: pulumi.decodeOptional(
        map['agentPoolProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterAgentPoolProfile.fromMap,
        ),
      ),
      apiServerAuthorizedIpRanges: pulumi.decodeOptional(
        map['apiServerAuthorizedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureActiveDirectoryRoleBasedAccessControls: pulumi.decodeOptional(
        map['azureActiveDirectoryRoleBasedAccessControls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterAzureActiveDirectoryRoleBasedAccessControl
              .fromMap,
        ),
      ),
      azurePolicyEnabled: pulumi.decodeOptional(
        map['azurePolicyEnabled'],
        pulumi.decodeBool,
      ),
      bootstrapProfiles: pulumi.decodeOptional(
        map['bootstrapProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterBootstrapProfile.fromMap,
        ),
      ),
      currentKubernetesVersion: pulumi.decodeOptional(
        map['currentKubernetesVersion'],
        pulumi.decodeString,
      ),
      diskEncryptionSetId: pulumi.decodeOptional(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      dnsPrefix: pulumi.decodeOptional(map['dnsPrefix'], pulumi.decodeString),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      httpApplicationRoutingEnabled: pulumi.decodeOptional(
        map['httpApplicationRoutingEnabled'],
        pulumi.decodeBool,
      ),
      httpApplicationRoutingZoneName: pulumi.decodeOptional(
        map['httpApplicationRoutingZoneName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterIdentity.fromMap,
        ),
      ),
      ingressApplicationGateways: pulumi.decodeOptional(
        map['ingressApplicationGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterIngressApplicationGateway.fromMap,
        ),
      ),
      keyManagementServices: pulumi.decodeOptional(
        map['keyManagementServices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterKeyManagementService.fromMap,
        ),
      ),
      keyVaultSecretsProviders: pulumi.decodeOptional(
        map['keyVaultSecretsProviders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterKeyVaultSecretsProvider.fromMap,
        ),
      ),
      kubeAdminConfigRaw: pulumi.decodeOptional(
        map['kubeAdminConfigRaw'],
        pulumi.decodeString,
      ),
      kubeAdminConfigs: pulumi.decodeOptional(
        map['kubeAdminConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterKubeAdminConfig.fromMap,
        ),
      ),
      kubeConfigRaw: pulumi.decodeOptional(
        map['kubeConfigRaw'],
        pulumi.decodeString,
      ),
      kubeConfigs: pulumi.decodeOptional(
        map['kubeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterKubeConfig.fromMap,
        ),
      ),
      kubeletIdentities: pulumi.decodeOptional(
        map['kubeletIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterKubeletIdentity.fromMap,
        ),
      ),
      kubernetesVersion: pulumi.decodeOptional(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      linuxProfiles: pulumi.decodeOptional(
        map['linuxProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterLinuxProfile.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      microsoftDefenders: pulumi.decodeOptional(
        map['microsoftDefenders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterMicrosoftDefender.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfiles: pulumi.decodeOptional(
        map['networkProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterNetworkProfile.fromMap,
        ),
      ),
      nodeResourceGroup: pulumi.decodeOptional(
        map['nodeResourceGroup'],
        pulumi.decodeString,
      ),
      nodeResourceGroupId: pulumi.decodeOptional(
        map['nodeResourceGroupId'],
        pulumi.decodeString,
      ),
      oidcIssuerEnabled: pulumi.decodeOptional(
        map['oidcIssuerEnabled'],
        pulumi.decodeBool,
      ),
      oidcIssuerUrl: pulumi.decodeOptional(
        map['oidcIssuerUrl'],
        pulumi.decodeString,
      ),
      omsAgents: pulumi.decodeOptional(
        map['omsAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterOmsAgent.fromMap,
        ),
      ),
      openServiceMeshEnabled: pulumi.decodeOptional(
        map['openServiceMeshEnabled'],
        pulumi.decodeBool,
      ),
      privateClusterEnabled: pulumi.decodeOptional(
        map['privateClusterEnabled'],
        pulumi.decodeBool,
      ),
      privateFqdn: pulumi.decodeOptional(
        map['privateFqdn'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleBasedAccessControlEnabled: pulumi.decodeOptional(
        map['roleBasedAccessControlEnabled'],
        pulumi.decodeBool,
      ),
      serviceMeshProfiles: pulumi.decodeOptional(
        map['serviceMeshProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterServiceMeshProfile.fromMap,
        ),
      ),
      servicePrincipals: pulumi.decodeOptional(
        map['servicePrincipals'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterServicePrincipal.fromMap,
        ),
      ),
      storageProfiles: pulumi.decodeOptional(
        map['storageProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterStorageProfile.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      windowsProfiles: pulumi.decodeOptional(
        map['windowsProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterWindowsProfile.fromMap,
        ),
      ),
    );
  }
}
