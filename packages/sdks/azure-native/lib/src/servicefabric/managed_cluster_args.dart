// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_type_versions_cleanup_policy.dart';
import 'azure_active_directory.dart';
import 'client_certificate.dart';
import 'cluster_upgrade_policy.dart';
import 'ip_tag.dart';
import 'load_balancing_rule.dart';
import 'network_security_rule.dart';
import 'service_endpoint.dart';
import 'settings_section_description.dart';
import 'sku.dart';
import 'subnet.dart';

/// {@template pulumi_servicefabric_managed_cluster_args_doc}
/// The set of arguments for ManagedCluster.
/// {@endtemplate}
/// {@macro pulumi_servicefabric_managed_cluster_args_doc}
class ManagedClusterArgs {
  /// List of add-on features to enable on the cluster.
  final pulumi.Input<List<dynamic>?>? addonFeatures;

  /// VM admin user password.
  final pulumi.Input<String?>? adminPassword;

  /// VM admin user name.
  final pulumi.Input<String> adminUserName;

  /// Setting this to true enables RDP access to the VM. The default NSG rule opens RDP port to Internet which can be overridden with custom Network Security Rules. The default value for this setting is false.
  final pulumi.Input<bool?>? allowRdpAccess;

  /// The policy used to clean up unused versions.
  final pulumi.Input<ApplicationTypeVersionsCleanupPolicy?>?
  applicationTypeVersionsCleanupPolicy;

  /// Auxiliary subnets for the cluster.
  final pulumi.Input<List<Subnet>?>? auxiliarySubnets;

  /// The AAD authentication settings of the cluster.
  final pulumi.Input<AzureActiveDirectory?>? azureActiveDirectory;

  /// The port used for client connections to the cluster.
  final pulumi.Input<int?>? clientConnectionPort;

  /// Client certificates that are allowed to manage the cluster.
  final pulumi.Input<List<ClientCertificate>?>? clients;

  /// The Service Fabric runtime version of the cluster. This property is required when **clusterUpgradeMode** is set to 'Manual'. To get list of available Service Fabric versions for new clusters use [ClusterVersion API](./ClusterVersion.md). To get the list of available version for existing clusters use **availableClusterVersions**.
  final pulumi.Input<String?>? clusterCodeVersion;

  /// The name of the cluster resource.
  final pulumi.Input<String?>? clusterName;

  /// Indicates when new cluster runtime version upgrades will be applied after they are released. By default is Wave0. Only applies when **clusterUpgradeMode** is set to 'Automatic'.
  final pulumi.Input<dynamic>? clusterUpgradeCadence;

  /// The upgrade mode of the cluster when new Service Fabric runtime version is available.
  final pulumi.Input<dynamic>? clusterUpgradeMode;

  /// Specify the resource id of a DDoS network protection plan that will be associated with the virtual network of the cluster.
  final pulumi.Input<String?>? ddosProtectionPlanId;

  /// The cluster dns name.
  final pulumi.Input<String> dnsName;

  /// Setting this to true enables automatic OS upgrade for the node types that are created using any platform OS image with version 'latest'. The default value for this setting is false.
  final pulumi.Input<bool?>? enableAutoOSUpgrade;

  /// If true, token-based authentication is not allowed on the HttpGatewayEndpoint. This is required to support TLS versions 1.3 and above. If token-based authentication is used, HttpGatewayTokenAuthConnectionPort must be defined.
  final pulumi.Input<bool?>? enableHttpGatewayExclusiveAuthMode;

  /// Setting this to true creates IPv6 address space for the default VNet used by the cluster. This setting cannot be changed once the cluster is created. The default value for this setting is false.
  final pulumi.Input<bool?>? enableIpv6;

  /// Setting this to true will link the IPv4 address as the ServicePublicIP of the IPv6 address. It can only be set to True if IPv6 is enabled on the cluster.
  final pulumi.Input<bool?>? enableServicePublicIP;

  /// The list of custom fabric settings to configure the cluster.
  final pulumi.Input<List<SettingsSectionDescription>?>? fabricSettings;

  /// The port used for HTTP connections to the cluster.
  final pulumi.Input<int?>? httpGatewayConnectionPort;

  /// The port used for token-auth based HTTPS connections to the cluster. Cannot be set to the same port as HttpGatewayEndpoint.
  final pulumi.Input<int?>? httpGatewayTokenAuthConnectionPort;

  /// The list of IP tags associated with the default public IP address of the cluster.
  final pulumi.Input<List<IpTag>?>? ipTags;

  /// Load balancing rules that are applied to the public load balancer of the cluster.
  final pulumi.Input<List<LoadBalancingRule>?>? loadBalancingRules;

  /// Azure resource location.
  final pulumi.Input<String?>? location;

  /// Custom Network Security Rules that are applied to the Virtual Network of the cluster.
  final pulumi.Input<List<NetworkSecurityRule>?>? networkSecurityRules;

  /// Specify the resource id of a public IPv4 prefix that the load balancer will allocate a public IPv4 address from. This setting cannot be changed once the cluster is created.
  final pulumi.Input<String?>? publicIPPrefixId;

  /// Specify the resource id of a public IPv6 prefix that the load balancer will allocate a public IPv6 address from. This setting cannot be changed once the cluster is created.
  final pulumi.Input<String?>? publicIPv6PrefixId;

  /// The name of the resource group.
  final pulumi.Input<String> resourceGroupName;

  /// Service endpoints for subnets in the cluster.
  final pulumi.Input<List<ServiceEndpoint>?>? serviceEndpoints;

  /// The sku of the managed cluster
  final pulumi.Input<Sku> sku;

  /// If specified, the node types for the cluster are created in this subnet instead of the default VNet. The **networkSecurityRules** specified for the cluster are also applied to this subnet. This setting cannot be changed once the cluster is created.
  final pulumi.Input<String?>? subnetId;

  /// Azure resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// The policy to use when upgrading the cluster.
  final pulumi.Input<ClusterUpgradePolicy?>? upgradeDescription;

  /// For new clusters, this parameter indicates that it uses Bring your own VNet, but the subnet is specified at node type level; and for such clusters, the subnetId property is required for node types.
  final pulumi.Input<bool?>? useCustomVnet;

  /// Indicates if the cluster has zone resiliency.
  final pulumi.Input<bool?>? zonalResiliency;

  /// Indicates the update mode for Cross Az clusters.
  final pulumi.Input<dynamic>? zonalUpdateMode;

  /// Creates a new [ManagedClusterArgs].
  /// [addonFeatures] List of add-on features to enable on the cluster.
  /// [adminPassword] VM admin user password.
  /// [adminUserName] VM admin user name.
  /// [allowRdpAccess] Setting this to true enables RDP access to the VM. The default NSG rule opens RDP port to Internet which can be overridden with custom Network Security Rules. The default value for this setting is false.
  /// [applicationTypeVersionsCleanupPolicy] The policy used to clean up unused versions.
  /// [auxiliarySubnets] Auxiliary subnets for the cluster.
  /// [azureActiveDirectory] The AAD authentication settings of the cluster.
  /// [clientConnectionPort] The port used for client connections to the cluster.
  /// [clients] Client certificates that are allowed to manage the cluster.
  /// [clusterCodeVersion] The Service Fabric runtime version of the cluster. This property is required when **clusterUpgradeMode** is set to 'Manual'. To get list of available Service Fabric versions for new clusters use [ClusterVersion API](./ClusterVersion.md). To get the list of available version for existing clusters use **availableClusterVersions**.
  /// [clusterName] The name of the cluster resource.
  /// [clusterUpgradeCadence] Indicates when new cluster runtime version upgrades will be applied after they are released. By default is Wave0. Only applies when **clusterUpgradeMode** is set to 'Automatic'.
  /// [clusterUpgradeMode] The upgrade mode of the cluster when new Service Fabric runtime version is available.
  /// [ddosProtectionPlanId] Specify the resource id of a DDoS network protection plan that will be associated with the virtual network of the cluster.
  /// [dnsName] The cluster dns name.
  /// [enableAutoOSUpgrade] Setting this to true enables automatic OS upgrade for the node types that are created using any platform OS image with version 'latest'. The default value for this setting is false.
  /// [enableHttpGatewayExclusiveAuthMode] If true, token-based authentication is not allowed on the HttpGatewayEndpoint. This is required to support TLS versions 1.3 and above. If token-based authentication is used, HttpGatewayTokenAuthConnectionPort must be defined.
  /// [enableIpv6] Setting this to true creates IPv6 address space for the default VNet used by the cluster. This setting cannot be changed once the cluster is created. The default value for this setting is false.
  /// [enableServicePublicIP] Setting this to true will link the IPv4 address as the ServicePublicIP of the IPv6 address. It can only be set to True if IPv6 is enabled on the cluster.
  /// [fabricSettings] The list of custom fabric settings to configure the cluster.
  /// [httpGatewayConnectionPort] The port used for HTTP connections to the cluster.
  /// [httpGatewayTokenAuthConnectionPort] The port used for token-auth based HTTPS connections to the cluster. Cannot be set to the same port as HttpGatewayEndpoint.
  /// [ipTags] The list of IP tags associated with the default public IP address of the cluster.
  /// [loadBalancingRules] Load balancing rules that are applied to the public load balancer of the cluster.
  /// [location] Azure resource location.
  /// [networkSecurityRules] Custom Network Security Rules that are applied to the Virtual Network of the cluster.
  /// [publicIPPrefixId] Specify the resource id of a public IPv4 prefix that the load balancer will allocate a public IPv4 address from. This setting cannot be changed once the cluster is created.
  /// [publicIPv6PrefixId] Specify the resource id of a public IPv6 prefix that the load balancer will allocate a public IPv6 address from. This setting cannot be changed once the cluster is created.
  /// [resourceGroupName] The name of the resource group.
  /// [serviceEndpoints] Service endpoints for subnets in the cluster.
  /// [sku] The sku of the managed cluster
  /// [subnetId] If specified, the node types for the cluster are created in this subnet instead of the default VNet. The **networkSecurityRules** specified for the cluster are also applied to this subnet. This setting cannot be changed once the cluster is created.
  /// [tags] Azure resource tags.
  /// [upgradeDescription] The policy to use when upgrading the cluster.
  /// [useCustomVnet] For new clusters, this parameter indicates that it uses Bring your own VNet, but the subnet is specified at node type level; and for such clusters, the subnetId property is required for node types.
  /// [zonalResiliency] Indicates if the cluster has zone resiliency.
  /// [zonalUpdateMode] Indicates the update mode for Cross Az clusters.
  new({
    this.addonFeatures,
    this.adminPassword,
    required this.adminUserName,
    this.allowRdpAccess,
    this.applicationTypeVersionsCleanupPolicy,
    this.auxiliarySubnets,
    this.azureActiveDirectory,
    pulumi.Input<int?>? clientConnectionPort,
    this.clients,
    this.clusterCodeVersion,
    this.clusterName,
    this.clusterUpgradeCadence,
    this.clusterUpgradeMode,
    this.ddosProtectionPlanId,
    required this.dnsName,
    this.enableAutoOSUpgrade,
    this.enableHttpGatewayExclusiveAuthMode,
    this.enableIpv6,
    this.enableServicePublicIP,
    this.fabricSettings,
    pulumi.Input<int?>? httpGatewayConnectionPort,
    this.httpGatewayTokenAuthConnectionPort,
    this.ipTags,
    this.loadBalancingRules,
    this.location,
    this.networkSecurityRules,
    this.publicIPPrefixId,
    this.publicIPv6PrefixId,
    required this.resourceGroupName,
    this.serviceEndpoints,
    required this.sku,
    this.subnetId,
    this.tags,
    this.upgradeDescription,
    this.useCustomVnet,
    pulumi.Input<bool?>? zonalResiliency,
    this.zonalUpdateMode,
  }) : clientConnectionPort =
           clientConnectionPort ?? pulumi.Input.fromValue(19000),
       httpGatewayConnectionPort =
           httpGatewayConnectionPort ?? pulumi.Input.fromValue(19080),
       zonalResiliency = zonalResiliency ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonFeatures': ?addonFeatures,
      'adminPassword': ?adminPassword,
      'adminUserName': adminUserName,
      'allowRdpAccess': ?allowRdpAccess,
      'applicationTypeVersionsCleanupPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationTypeVersionsCleanupPolicy,
            Map<String, dynamic>
          >(applicationTypeVersionsCleanupPolicy, (value) => value.toMap()),
      'auxiliarySubnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<Subnet>,
            List<Map<String, dynamic>>
          >(
            auxiliarySubnets,
            (value) => pulumi.Input.encodeList<Subnet, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'azureActiveDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            AzureActiveDirectory,
            Map<String, dynamic>
          >(azureActiveDirectory, (value) => value.toMap()),
      'clientConnectionPort': ?clientConnectionPort,
      'clients':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClientCertificate>,
            List<Map<String, dynamic>>
          >(
            clients,
            (value) =>
                pulumi.Input.encodeList<
                  ClientCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clusterCodeVersion': ?clusterCodeVersion,
      'clusterName': ?clusterName,
      'clusterUpgradeCadence': ?clusterUpgradeCadence,
      'clusterUpgradeMode': ?clusterUpgradeMode,
      'ddosProtectionPlanId': ?ddosProtectionPlanId,
      'dnsName': dnsName,
      'enableAutoOSUpgrade': ?enableAutoOSUpgrade,
      'enableHttpGatewayExclusiveAuthMode': ?enableHttpGatewayExclusiveAuthMode,
      'enableIpv6': ?enableIpv6,
      'enableServicePublicIP': ?enableServicePublicIP,
      'fabricSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<SettingsSectionDescription>,
            List<Map<String, dynamic>>
          >(
            fabricSettings,
            (value) =>
                pulumi.Input.encodeList<
                  SettingsSectionDescription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpGatewayConnectionPort': ?httpGatewayConnectionPort,
      'httpGatewayTokenAuthConnectionPort': ?httpGatewayTokenAuthConnectionPort,
      'ipTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpTag>,
            List<Map<String, dynamic>>
          >(
            ipTags,
            (value) => pulumi.Input.encodeList<IpTag, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'loadBalancingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancingRule>,
            List<Map<String, dynamic>>
          >(
            loadBalancingRules,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancingRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'networkSecurityRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkSecurityRule>,
            List<Map<String, dynamic>>
          >(
            networkSecurityRules,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkSecurityRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicIPPrefixId': ?publicIPPrefixId,
      'publicIPv6PrefixId': ?publicIPv6PrefixId,
      'resourceGroupName': resourceGroupName,
      'serviceEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceEndpoint>,
            List<Map<String, dynamic>>
          >(
            serviceEndpoints,
            (value) =>
                pulumi.Input.encodeList<ServiceEndpoint, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'subnetId': ?subnetId,
      'tags': ?tags,
      'upgradeDescription':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUpgradePolicy,
            Map<String, dynamic>
          >(upgradeDescription, (value) => value.toMap()),
      'useCustomVnet': ?useCustomVnet,
      'zonalResiliency': ?zonalResiliency,
      'zonalUpdateMode': ?zonalUpdateMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonFeatures: pulumi.decodeOptionalInput(
        map['addonFeatures'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      adminPassword: pulumi.decodeOptionalInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      adminUserName: pulumi.decodeInput(
        map['adminUserName'],
        pulumi.decodeString,
      ),
      allowRdpAccess: pulumi.decodeOptionalInput(
        map['allowRdpAccess'],
        pulumi.decodeBool,
      ),
      applicationTypeVersionsCleanupPolicy: pulumi.decodeOptionalObjectInput(
        map['applicationTypeVersionsCleanupPolicy'],
        ApplicationTypeVersionsCleanupPolicy.fromMap,
      ),
      auxiliarySubnets: pulumi.decodeOptionalInput(
        map['auxiliarySubnets'],
        (value) => pulumi.decodeObjectList(value, Subnet.fromMap),
      ),
      azureActiveDirectory: pulumi.decodeOptionalObjectInput(
        map['azureActiveDirectory'],
        AzureActiveDirectory.fromMap,
      ),
      clientConnectionPort: pulumi.decodeOptionalInput(
        map['clientConnectionPort'],
        pulumi.decodeInt,
      ),
      clients: pulumi.decodeOptionalInput(
        map['clients'],
        (value) => pulumi.decodeObjectList(value, ClientCertificate.fromMap),
      ),
      clusterCodeVersion: pulumi.decodeOptionalInput(
        map['clusterCodeVersion'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      clusterUpgradeCadence: pulumi.decodeOptionalInput(
        map['clusterUpgradeCadence'],
        (value) => value,
      ),
      clusterUpgradeMode: pulumi.decodeOptionalInput(
        map['clusterUpgradeMode'],
        (value) => value,
      ),
      ddosProtectionPlanId: pulumi.decodeOptionalInput(
        map['ddosProtectionPlanId'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeInput(map['dnsName'], pulumi.decodeString),
      enableAutoOSUpgrade: pulumi.decodeOptionalInput(
        map['enableAutoOSUpgrade'],
        pulumi.decodeBool,
      ),
      enableHttpGatewayExclusiveAuthMode: pulumi.decodeOptionalInput(
        map['enableHttpGatewayExclusiveAuthMode'],
        pulumi.decodeBool,
      ),
      enableIpv6: pulumi.decodeOptionalInput(
        map['enableIpv6'],
        pulumi.decodeBool,
      ),
      enableServicePublicIP: pulumi.decodeOptionalInput(
        map['enableServicePublicIP'],
        pulumi.decodeBool,
      ),
      fabricSettings: pulumi.decodeOptionalInput(
        map['fabricSettings'],
        (value) =>
            pulumi.decodeObjectList(value, SettingsSectionDescription.fromMap),
      ),
      httpGatewayConnectionPort: pulumi.decodeOptionalInput(
        map['httpGatewayConnectionPort'],
        pulumi.decodeInt,
      ),
      httpGatewayTokenAuthConnectionPort: pulumi.decodeOptionalInput(
        map['httpGatewayTokenAuthConnectionPort'],
        pulumi.decodeInt,
      ),
      ipTags: pulumi.decodeOptionalInput(
        map['ipTags'],
        (value) => pulumi.decodeObjectList(value, IpTag.fromMap),
      ),
      loadBalancingRules: pulumi.decodeOptionalInput(
        map['loadBalancingRules'],
        (value) => pulumi.decodeObjectList(value, LoadBalancingRule.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkSecurityRules: pulumi.decodeOptionalInput(
        map['networkSecurityRules'],
        (value) => pulumi.decodeObjectList(value, NetworkSecurityRule.fromMap),
      ),
      publicIPPrefixId: pulumi.decodeOptionalInput(
        map['publicIPPrefixId'],
        pulumi.decodeString,
      ),
      publicIPv6PrefixId: pulumi.decodeOptionalInput(
        map['publicIPv6PrefixId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceEndpoints: pulumi.decodeOptionalInput(
        map['serviceEndpoints'],
        (value) => pulumi.decodeObjectList(value, ServiceEndpoint.fromMap),
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradeDescription: pulumi.decodeOptionalObjectInput(
        map['upgradeDescription'],
        ClusterUpgradePolicy.fromMap,
      ),
      useCustomVnet: pulumi.decodeOptionalInput(
        map['useCustomVnet'],
        pulumi.decodeBool,
      ),
      zonalResiliency: pulumi.decodeOptionalInput(
        map['zonalResiliency'],
        pulumi.decodeBool,
      ),
      zonalUpdateMode: pulumi.decodeOptionalInput(
        map['zonalUpdateMode'],
        (value) => value,
      ),
    );
  }
}
