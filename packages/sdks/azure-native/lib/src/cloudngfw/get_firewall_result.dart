// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dnssettings_response.dart';
import 'frontend_setting_response.dart';
import 'managed_identity_properties_response.dart';
import 'marketplace_details_response.dart';
import 'network_profile_response.dart';
import 'panorama_config_response.dart';
import 'plan_data_response.dart';
import 'rulestack_details_response.dart';
import 'strata_cloud_manager_config_response.dart';
import 'system_data_response.dart';

/// Result data returned by getFirewall.
class const GetFirewallResult({
  /// Associated Rulestack
  final RulestackDetailsResponse? associatedRulestack,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// DNS settings for Firewall
  final DNSSettingsResponse? dnsSettings,

  /// Frontend settings for Firewall
  final List<FrontendSettingResponse>? frontEndSettings,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The managed service identities assigned to this resource.
  final ManagedIdentityPropertiesResponse? identity,

  /// Panorama Managed: Default is False. Default will be CloudSec managed
  final String? isPanoramaManaged,

  /// Strata Cloud Managed: Default is False. Default will be CloudSec managed
  final String? isStrataCloudManaged,

  /// The geo-location where the resource lives
  final String? location,

  /// Marketplace details
  final MarketplaceDetailsResponse? marketplaceDetails,

  /// The name of the resource
  final String? name,

  /// Network settings
  final NetworkProfileResponse? networkProfile,

  /// panEtag info
  final String? panEtag,

  /// Panorama Configuration
  final PanoramaConfigResponse? panoramaConfig,

  /// Billing plan information.
  final PlanDataResponse? planData,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Strata Cloud Manager Configuration, only applicable if Strata Cloud Manager is selected.
  final StrataCloudManagerConfigResponse? strataCloudManagerConfig,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedRulestack': ?associatedRulestack?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'dnsSettings': ?dnsSettings?.toMap(),
      'frontEndSettings': ?switch (frontEndSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            FrontendSettingResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identity': ?identity?.toMap(),
      'isPanoramaManaged': ?isPanoramaManaged,
      'isStrataCloudManaged': ?isStrataCloudManaged,
      'location': ?location,
      'marketplaceDetails': ?marketplaceDetails?.toMap(),
      'name': ?name,
      'networkProfile': ?networkProfile?.toMap(),
      'panEtag': ?panEtag,
      'panoramaConfig': ?panoramaConfig?.toMap(),
      'planData': ?planData?.toMap(),
      'provisioningState': ?provisioningState,
      'strataCloudManagerConfig': ?strataCloudManagerConfig?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedRulestack: pulumi.decodeNullableObject(
        map['associatedRulestack'],
        RulestackDetailsResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dnsSettings: pulumi.decodeNullableObject(
        map['dnsSettings'],
        DNSSettingsResponse.fromMap,
      ),
      frontEndSettings: pulumi.decodeOptional(
        map['frontEndSettings'],
        (value) =>
            pulumi.decodeObjectList(value, FrontendSettingResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedIdentityPropertiesResponse.fromMap,
      ),
      isPanoramaManaged: pulumi.decodeOptional(
        map['isPanoramaManaged'],
        pulumi.decodeString,
      ),
      isStrataCloudManaged: pulumi.decodeOptional(
        map['isStrataCloudManaged'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      marketplaceDetails: pulumi.decodeNullableObject(
        map['marketplaceDetails'],
        MarketplaceDetailsResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeNullableObject(
        map['networkProfile'],
        NetworkProfileResponse.fromMap,
      ),
      panEtag: pulumi.decodeOptional(map['panEtag'], pulumi.decodeString),
      panoramaConfig: pulumi.decodeNullableObject(
        map['panoramaConfig'],
        PanoramaConfigResponse.fromMap,
      ),
      planData: pulumi.decodeNullableObject(
        map['planData'],
        PlanDataResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      strataCloudManagerConfig: pulumi.decodeNullableObject(
        map['strataCloudManagerConfig'],
        StrataCloudManagerConfigResponse.fromMap,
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
    );
  }
}
