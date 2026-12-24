// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ase_v3_networking_configuration.dart';
import 'custom_dns_suffix_configuration.dart';
import 'name_value_pair.dart';
import 'virtual_network_profile.dart';

/// {@template pulumi_web_app_service_environment_args_doc}
/// The set of arguments for AppServiceEnvironment.
/// {@endtemplate}
/// {@macro pulumi_web_app_service_environment_args_doc}
class AppServiceEnvironmentArgs {
  /// Custom settings for changing the behavior of the App Service Environment.
  final pulumi.Input<List<NameValuePair>?>? clusterSettings;

  /// Full view of the custom domain suffix configuration for ASEv3.
  final pulumi.Input<CustomDnsSuffixConfiguration?>?
  customDnsSuffixConfiguration;

  /// Dedicated Host Count
  final pulumi.Input<int?>? dedicatedHostCount;

  /// DNS suffix of the App Service Environment.
  final pulumi.Input<String?>? dnsSuffix;

  /// Scale factor for front-ends.
  final pulumi.Input<int?>? frontEndScaleFactor;

  /// Specifies which endpoints to serve internally in the Virtual Network for the App Service Environment.
  final pulumi.Input<dynamic>? internalLoadBalancingMode;

  /// Number of IP SSL addresses reserved for the App Service Environment.
  final pulumi.Input<int?>? ipsslAddressCount;

  /// Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  final pulumi.Input<String?>? kind;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Front-end VM size, e.g. "Medium", "Large".
  final pulumi.Input<String?>? multiSize;

  /// Name of the App Service Environment.
  final pulumi.Input<String?>? name;

  /// Full view of networking configuration for an ASE.
  final pulumi.Input<AseV3NetworkingConfiguration?>? networkingConfiguration;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Upgrade Preference
  final pulumi.Input<dynamic>? upgradePreference;

  /// User added ip ranges to whitelist on ASE db
  final pulumi.Input<List<String>?>? userWhitelistedIpRanges;

  /// Description of the Virtual Network.
  final pulumi.Input<VirtualNetworkProfile> virtualNetwork;

  /// Whether or not this App Service Environment is zone-redundant.
  final pulumi.Input<bool?>? zoneRedundant;

  /// Creates a new [AppServiceEnvironmentArgs].
  /// [clusterSettings] Custom settings for changing the behavior of the App Service Environment.
  /// [customDnsSuffixConfiguration] Full view of the custom domain suffix configuration for ASEv3.
  /// [dedicatedHostCount] Dedicated Host Count
  /// [dnsSuffix] DNS suffix of the App Service Environment.
  /// [frontEndScaleFactor] Scale factor for front-ends.
  /// [internalLoadBalancingMode] Specifies which endpoints to serve internally in the Virtual Network for the App Service Environment.
  /// [ipsslAddressCount] Number of IP SSL addresses reserved for the App Service Environment.
  /// [kind] Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  /// [location] The geo-location where the resource lives
  /// [multiSize] Front-end VM size, e.g. "Medium", "Large".
  /// [name] Name of the App Service Environment.
  /// [networkingConfiguration] Full view of networking configuration for an ASE.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [tags] Resource tags.
  /// [upgradePreference] Upgrade Preference
  /// [userWhitelistedIpRanges] User added ip ranges to whitelist on ASE db
  /// [virtualNetwork] Description of the Virtual Network.
  /// [zoneRedundant] Whether or not this App Service Environment is zone-redundant.
  new({
    this.clusterSettings,
    this.customDnsSuffixConfiguration,
    this.dedicatedHostCount,
    this.dnsSuffix,
    this.frontEndScaleFactor,
    this.internalLoadBalancingMode,
    this.ipsslAddressCount,
    this.kind,
    this.location,
    this.multiSize,
    this.name,
    this.networkingConfiguration,
    required this.resourceGroupName,
    this.tags,
    pulumi.Input<dynamic>? upgradePreference,
    this.userWhitelistedIpRanges,
    required this.virtualNetwork,
    this.zoneRedundant,
  }) : upgradePreference = upgradePreference ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<NameValuePair>,
            List<Map<String, dynamic>>
          >(
            clusterSettings,
            (value) =>
                pulumi.Input.encodeList<NameValuePair, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'customDnsSuffixConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CustomDnsSuffixConfiguration,
            Map<String, dynamic>
          >(customDnsSuffixConfiguration, (value) => value.toMap()),
      'dedicatedHostCount': ?dedicatedHostCount,
      'dnsSuffix': ?dnsSuffix,
      'frontEndScaleFactor': ?frontEndScaleFactor,
      'internalLoadBalancingMode': ?internalLoadBalancingMode,
      'ipsslAddressCount': ?ipsslAddressCount,
      'kind': ?kind,
      'location': ?location,
      'multiSize': ?multiSize,
      'name': ?name,
      'networkingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AseV3NetworkingConfiguration,
            Map<String, dynamic>
          >(networkingConfiguration, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'upgradePreference': ?upgradePreference,
      'userWhitelistedIpRanges': ?userWhitelistedIpRanges,
      'virtualNetwork':
          pulumi.Input.mapInputValue<
            VirtualNetworkProfile,
            Map<String, dynamic>
          >(virtualNetwork, (value) => value.toMap()),
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSettings: pulumi.decodeOptionalInput(
        map['clusterSettings'],
        (value) => pulumi.decodeObjectList(value, NameValuePair.fromMap),
      ),
      customDnsSuffixConfiguration: pulumi.decodeOptionalObjectInput(
        map['customDnsSuffixConfiguration'],
        CustomDnsSuffixConfiguration.fromMap,
      ),
      dedicatedHostCount: pulumi.decodeOptionalInput(
        map['dedicatedHostCount'],
        pulumi.decodeInt,
      ),
      dnsSuffix: pulumi.decodeOptionalInput(
        map['dnsSuffix'],
        pulumi.decodeString,
      ),
      frontEndScaleFactor: pulumi.decodeOptionalInput(
        map['frontEndScaleFactor'],
        pulumi.decodeInt,
      ),
      internalLoadBalancingMode: pulumi.decodeOptionalInput(
        map['internalLoadBalancingMode'],
        (value) => value,
      ),
      ipsslAddressCount: pulumi.decodeOptionalInput(
        map['ipsslAddressCount'],
        pulumi.decodeInt,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      multiSize: pulumi.decodeOptionalInput(
        map['multiSize'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkingConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkingConfiguration'],
        AseV3NetworkingConfiguration.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradePreference: pulumi.decodeOptionalInput(
        map['upgradePreference'],
        (value) => value,
      ),
      userWhitelistedIpRanges: pulumi.decodeOptionalInput(
        map['userWhitelistedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetwork: pulumi.decodeObjectInput(
        map['virtualNetwork'],
        VirtualNetworkProfile.fromMap,
      ),
      zoneRedundant: pulumi.decodeOptionalInput(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
