// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_resource_manager_managed_identity_properties.dart';
import 'dnssettings.dart';
import 'frontend_setting.dart';
import 'marketplace_details.dart';
import 'network_profile.dart';
import 'panorama_config.dart';
import 'plan_data.dart';
import 'rulestack_details.dart';
import 'strata_cloud_manager_config.dart';

/// {@template pulumi_cloudngfw_firewall_args_doc}
/// The set of arguments for Firewall.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_firewall_args_doc}
class const FirewallArgs({
  /// Associated Rulestack
  final pulumi.Input<RulestackDetails?>? associatedRulestack,

  /// DNS settings for Firewall
  required final pulumi.Input<DNSSettings> dnsSettings,

  /// Firewall resource name
  final pulumi.Input<String?>? firewallName,

  /// Frontend settings for Firewall
  final pulumi.Input<List<FrontendSetting>?>? frontEndSettings,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<AzureResourceManagerManagedIdentityProperties?>? identity,

  /// Panorama Managed: Default is False. Default will be CloudSec managed
  final pulumi.Input<dynamic>? isPanoramaManaged,

  /// Strata Cloud Managed: Default is False. Default will be CloudSec managed
  final pulumi.Input<dynamic>? isStrataCloudManaged,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Marketplace details
  required final pulumi.Input<MarketplaceDetails> marketplaceDetails,

  /// Network settings
  required final pulumi.Input<NetworkProfile> networkProfile,

  /// panEtag info
  final pulumi.Input<String?>? panEtag,

  /// Panorama Configuration
  final pulumi.Input<PanoramaConfig?>? panoramaConfig,

  /// Billing plan information.
  required final pulumi.Input<PlanData> planData,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Strata Cloud Manager Configuration, only applicable if Strata Cloud Manager is selected.
  final pulumi.Input<StrataCloudManagerConfig?>? strataCloudManagerConfig,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedRulestack':
          ?pulumi.Input.mapOptionalInputValue<
            RulestackDetails,
            Map<String, dynamic>
          >(associatedRulestack, (value) => value.toMap()),
      'dnsSettings':
          pulumi.Input.mapInputValue<DNSSettings, Map<String, dynamic>>(
            dnsSettings,
            (value) => value.toMap(),
          ),
      'firewallName': ?firewallName,
      'frontEndSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontendSetting>,
            List<Map<String, dynamic>>
          >(
            frontEndSettings,
            (value) =>
                pulumi.Input.encodeList<FrontendSetting, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AzureResourceManagerManagedIdentityProperties,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'isPanoramaManaged': ?isPanoramaManaged,
      'isStrataCloudManaged': ?isStrataCloudManaged,
      'location': ?location,
      'marketplaceDetails':
          pulumi.Input.mapInputValue<MarketplaceDetails, Map<String, dynamic>>(
            marketplaceDetails,
            (value) => value.toMap(),
          ),
      'networkProfile':
          pulumi.Input.mapInputValue<NetworkProfile, Map<String, dynamic>>(
            networkProfile,
            (value) => value.toMap(),
          ),
      'panEtag': ?panEtag,
      'panoramaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PanoramaConfig,
            Map<String, dynamic>
          >(panoramaConfig, (value) => value.toMap()),
      'planData': pulumi.Input.mapInputValue<PlanData, Map<String, dynamic>>(
        planData,
        (value) => value.toMap(),
      ),
      'resourceGroupName': resourceGroupName,
      'strataCloudManagerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StrataCloudManagerConfig,
            Map<String, dynamic>
          >(strataCloudManagerConfig, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedRulestack: pulumi.decodeOptionalObjectInput(
        map['associatedRulestack'],
        RulestackDetails.fromMap,
      ),
      dnsSettings: pulumi.decodeObjectInput(
        map['dnsSettings'],
        DNSSettings.fromMap,
      ),
      firewallName: pulumi.decodeOptionalInput(
        map['firewallName'],
        pulumi.decodeString,
      ),
      frontEndSettings: pulumi.decodeOptionalInput(
        map['frontEndSettings'],
        (value) => pulumi.decodeObjectList(value, FrontendSetting.fromMap),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AzureResourceManagerManagedIdentityProperties.fromMap,
      ),
      isPanoramaManaged: pulumi.decodeOptionalInput(
        map['isPanoramaManaged'],
        (value) => value,
      ),
      isStrataCloudManaged: pulumi.decodeOptionalInput(
        map['isStrataCloudManaged'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      marketplaceDetails: pulumi.decodeObjectInput(
        map['marketplaceDetails'],
        MarketplaceDetails.fromMap,
      ),
      networkProfile: pulumi.decodeObjectInput(
        map['networkProfile'],
        NetworkProfile.fromMap,
      ),
      panEtag: pulumi.decodeOptionalInput(map['panEtag'], pulumi.decodeString),
      panoramaConfig: pulumi.decodeOptionalObjectInput(
        map['panoramaConfig'],
        PanoramaConfig.fromMap,
      ),
      planData: pulumi.decodeObjectInput(map['planData'], PlanData.fromMap),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      strataCloudManagerConfig: pulumi.decodeOptionalObjectInput(
        map['strataCloudManagerConfig'],
        StrataCloudManagerConfig.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
