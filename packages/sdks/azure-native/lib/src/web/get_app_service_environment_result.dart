// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ase_v3_networking_configuration_response.dart';
import 'custom_dns_suffix_configuration_response.dart';
import 'name_value_pair_response.dart';
import 'system_data_response.dart';
import 'virtual_network_profile_response.dart';

/// Result data returned by getAppServiceEnvironment.
class GetAppServiceEnvironmentResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Custom settings for changing the behavior of the App Service Environment.
  final List<NameValuePairResponse>? clusterSettings;

  /// Full view of the custom domain suffix configuration for ASEv3.
  final CustomDnsSuffixConfigurationResponse? customDnsSuffixConfiguration;

  /// Dedicated Host Count
  final int? dedicatedHostCount;

  /// DNS suffix of the App Service Environment.
  final String? dnsSuffix;

  /// Scale factor for front-ends.
  final int? frontEndScaleFactor;

  /// Flag that displays whether an ASE has linux workers or not
  final bool? hasLinuxWorkers;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Specifies which endpoints to serve internally in the Virtual Network for the App Service Environment.
  final String? internalLoadBalancingMode;

  /// Number of IP SSL addresses reserved for the App Service Environment.
  final int? ipsslAddressCount;

  /// Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  final String? kind;

  /// The geo-location where the resource lives
  final String? location;

  /// Maximum number of VMs in the App Service Environment.
  final int? maximumNumberOfMachines;

  /// Number of front-end instances.
  final int? multiRoleCount;

  /// Front-end VM size, e.g. "Medium", "Large".
  final String? multiSize;

  /// The name of the resource
  final String? name;

  /// Full view of networking configuration for an ASE.
  final AseV3NetworkingConfigurationResponse? networkingConfiguration;

  /// Provisioning state of the App Service Environment.
  final String? provisioningState;

  /// Current status of the App Service Environment.
  final String? status;

  /// &lt;code&gt;true&lt;/code&gt; if the App Service Environment is suspended; otherwise, &lt;code&gt;false&lt;/code&gt;. The environment can be suspended, e.g. when the management endpoint is no longer available
  /// (most likely because NSG blocked the incoming traffic).
  final bool? suspended;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Whether an upgrade is available for this App Service Environment.
  final String? upgradeAvailability;

  /// Upgrade Preference
  final String? upgradePreference;

  /// User added ip ranges to whitelist on ASE db
  final List<String>? userWhitelistedIpRanges;

  /// Description of the Virtual Network.
  final VirtualNetworkProfileResponse? virtualNetwork;

  /// Whether or not this App Service Environment is zone-redundant.
  final bool? zoneRedundant;

  /// Creates a new [GetAppServiceEnvironmentResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [clusterSettings] Custom settings for changing the behavior of the App Service Environment.
  /// [customDnsSuffixConfiguration] Full view of the custom domain suffix configuration for ASEv3.
  /// [dedicatedHostCount] Dedicated Host Count
  /// [dnsSuffix] DNS suffix of the App Service Environment.
  /// [frontEndScaleFactor] Scale factor for front-ends.
  /// [hasLinuxWorkers] Flag that displays whether an ASE has linux workers or not
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [internalLoadBalancingMode] Specifies which endpoints to serve internally in the Virtual Network for the App Service Environment.
  /// [ipsslAddressCount] Number of IP SSL addresses reserved for the App Service Environment.
  /// [kind] Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  /// [location] The geo-location where the resource lives
  /// [maximumNumberOfMachines] Maximum number of VMs in the App Service Environment.
  /// [multiRoleCount] Number of front-end instances.
  /// [multiSize] Front-end VM size, e.g. "Medium", "Large".
  /// [name] The name of the resource
  /// [networkingConfiguration] Full view of networking configuration for an ASE.
  /// [provisioningState] Provisioning state of the App Service Environment.
  /// [status] Current status of the App Service Environment.
  /// [suspended] &lt;code&gt;true&lt;/code&gt; if the App Service Environment is suspended; otherwise, &lt;code&gt;false&lt;/code&gt;. The environment can be suspended, e.g. when the management endpoint is no longer available
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [upgradeAvailability] Whether an upgrade is available for this App Service Environment.
  /// [upgradePreference] Upgrade Preference
  /// [userWhitelistedIpRanges] User added ip ranges to whitelist on ASE db
  /// [virtualNetwork] Description of the Virtual Network.
  /// [zoneRedundant] Whether or not this App Service Environment is zone-redundant.
  new({
    this.azureApiVersion,
    this.clusterSettings,
    this.customDnsSuffixConfiguration,
    this.dedicatedHostCount,
    this.dnsSuffix,
    this.frontEndScaleFactor,
    this.hasLinuxWorkers,
    this.id,
    this.internalLoadBalancingMode,
    this.ipsslAddressCount,
    this.kind,
    this.location,
    this.maximumNumberOfMachines,
    this.multiRoleCount,
    this.multiSize,
    this.name,
    this.networkingConfiguration,
    this.provisioningState,
    this.status,
    this.suspended,
    this.systemData,
    this.tags,
    this.type,
    this.upgradeAvailability,
    String? upgradePreference,
    this.userWhitelistedIpRanges,
    this.virtualNetwork,
    this.zoneRedundant,
  }) : upgradePreference = upgradePreference ?? 'None';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'clusterSettings': ?switch (clusterSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<NameValuePairResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'customDnsSuffixConfiguration': ?customDnsSuffixConfiguration?.toMap(),
      'dedicatedHostCount': ?dedicatedHostCount,
      'dnsSuffix': ?dnsSuffix,
      'frontEndScaleFactor': ?frontEndScaleFactor,
      'hasLinuxWorkers': ?hasLinuxWorkers,
      'id': ?id,
      'internalLoadBalancingMode': ?internalLoadBalancingMode,
      'ipsslAddressCount': ?ipsslAddressCount,
      'kind': ?kind,
      'location': ?location,
      'maximumNumberOfMachines': ?maximumNumberOfMachines,
      'multiRoleCount': ?multiRoleCount,
      'multiSize': ?multiSize,
      'name': ?name,
      'networkingConfiguration': ?networkingConfiguration?.toMap(),
      'provisioningState': ?provisioningState,
      'status': ?status,
      'suspended': ?suspended,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'upgradeAvailability': ?upgradeAvailability,
      'upgradePreference': ?upgradePreference,
      'userWhitelistedIpRanges': ?userWhitelistedIpRanges,
      'virtualNetwork': ?virtualNetwork?.toMap(),
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterSettings: pulumi.decodeOptional(
        map['clusterSettings'],
        (value) =>
            pulumi.decodeObjectList(value, NameValuePairResponse.fromMap),
      ),
      customDnsSuffixConfiguration: pulumi.decodeNullableObject(
        map['customDnsSuffixConfiguration'],
        CustomDnsSuffixConfigurationResponse.fromMap,
      ),
      dedicatedHostCount: pulumi.decodeOptional(
        map['dedicatedHostCount'],
        pulumi.decodeInt,
      ),
      dnsSuffix: pulumi.decodeOptional(map['dnsSuffix'], pulumi.decodeString),
      frontEndScaleFactor: pulumi.decodeOptional(
        map['frontEndScaleFactor'],
        pulumi.decodeInt,
      ),
      hasLinuxWorkers: pulumi.decodeOptional(
        map['hasLinuxWorkers'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internalLoadBalancingMode: pulumi.decodeOptional(
        map['internalLoadBalancingMode'],
        pulumi.decodeString,
      ),
      ipsslAddressCount: pulumi.decodeOptional(
        map['ipsslAddressCount'],
        pulumi.decodeInt,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maximumNumberOfMachines: pulumi.decodeOptional(
        map['maximumNumberOfMachines'],
        pulumi.decodeInt,
      ),
      multiRoleCount: pulumi.decodeOptional(
        map['multiRoleCount'],
        pulumi.decodeInt,
      ),
      multiSize: pulumi.decodeOptional(map['multiSize'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkingConfiguration: pulumi.decodeNullableObject(
        map['networkingConfiguration'],
        AseV3NetworkingConfigurationResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      suspended: pulumi.decodeOptional(map['suspended'], pulumi.decodeBool),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      upgradeAvailability: pulumi.decodeOptional(
        map['upgradeAvailability'],
        pulumi.decodeString,
      ),
      upgradePreference: pulumi.decodeOptional(
        map['upgradePreference'],
        pulumi.decodeString,
      ),
      userWhitelistedIpRanges: pulumi.decodeOptional(
        map['userWhitelistedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetwork: pulumi.decodeNullableObject(
        map['virtualNetwork'],
        VirtualNetworkProfileResponse.fromMap,
      ),
      zoneRedundant: pulumi.decodeOptional(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
