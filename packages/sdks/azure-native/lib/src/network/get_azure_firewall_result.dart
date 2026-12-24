// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_firewall_application_rule_collection_response.dart';
import 'azure_firewall_autoscale_configuration_response.dart';
import 'azure_firewall_ip_groups_response.dart';
import 'azure_firewall_ipconfiguration_response.dart';
import 'azure_firewall_nat_rule_collection_response.dart';
import 'azure_firewall_network_rule_collection_response.dart';
import 'azure_firewall_sku_response.dart';
import 'hub_ipaddresses_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getAzureFirewall.
class const GetAzureFirewallResult({
  /// The additional properties used to further config this azure firewall.
  final Map<String, String>? additionalProperties,

  /// Collection of application rule collections used by Azure Firewall.
  final List<AzureFirewallApplicationRuleCollectionResponse>?
  applicationRuleCollections,

  /// Properties to provide a custom autoscale configuration to this azure firewall.
  final AzureFirewallAutoscaleConfigurationResponse? autoscaleConfiguration,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The firewallPolicy associated with this azure firewall.
  final SubResourceResponse? firewallPolicy,

  /// IP addresses associated with AzureFirewall.
  final HubIPAddressesResponse? hubIPAddresses,

  /// Resource ID.
  final String? id,

  /// IP configuration of the Azure Firewall resource.
  final List<AzureFirewallIPConfigurationResponse>? ipConfigurations,

  /// IpGroups associated with AzureFirewall.
  final List<AzureFirewallIpGroupsResponse>? ipGroups,

  /// Resource location.
  final String? location,

  /// IP configuration of the Azure Firewall used for management traffic.
  final AzureFirewallIPConfigurationResponse? managementIpConfiguration,

  /// Resource name.
  final String? name,

  /// Collection of NAT rule collections used by Azure Firewall.
  final List<AzureFirewallNatRuleCollectionResponse>? natRuleCollections,

  /// Collection of network rule collections used by Azure Firewall.
  final List<AzureFirewallNetworkRuleCollectionResponse>?
  networkRuleCollections,

  /// The provisioning state of the Azure firewall resource.
  final String? provisioningState,

  /// The Azure Firewall Resource SKU.
  final AzureFirewallSkuResponse? sku,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The operation mode for Threat Intelligence.
  final String? threatIntelMode,

  /// Resource type.
  final String? type,

  /// The virtualHub to which the firewall belongs.
  final SubResourceResponse? virtualHub,

  /// A list of availability zones denoting where the resource needs to come from.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'applicationRuleCollections': ?switch (applicationRuleCollections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AzureFirewallApplicationRuleCollectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'autoscaleConfiguration': ?autoscaleConfiguration?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'firewallPolicy': ?firewallPolicy?.toMap(),
      'hubIPAddresses': ?hubIPAddresses?.toMap(),
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AzureFirewallIPConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ipGroups': ?switch (ipGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AzureFirewallIpGroupsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'managementIpConfiguration': ?managementIpConfiguration?.toMap(),
      'name': ?name,
      'natRuleCollections': ?switch (natRuleCollections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AzureFirewallNatRuleCollectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'networkRuleCollections': ?switch (networkRuleCollections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AzureFirewallNetworkRuleCollectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'threatIntelMode': ?threatIntelMode,
      'type': ?type,
      'virtualHub': ?virtualHub?.toMap(),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptional(
        map['additionalProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      applicationRuleCollections: pulumi.decodeOptional(
        map['applicationRuleCollections'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallApplicationRuleCollectionResponse.fromMap,
        ),
      ),
      autoscaleConfiguration: pulumi.decodeNullableObject(
        map['autoscaleConfiguration'],
        AzureFirewallAutoscaleConfigurationResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      firewallPolicy: pulumi.decodeNullableObject(
        map['firewallPolicy'],
        SubResourceResponse.fromMap,
      ),
      hubIPAddresses: pulumi.decodeNullableObject(
        map['hubIPAddresses'],
        HubIPAddressesResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallIPConfigurationResponse.fromMap,
        ),
      ),
      ipGroups: pulumi.decodeOptional(
        map['ipGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallIpGroupsResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementIpConfiguration: pulumi.decodeNullableObject(
        map['managementIpConfiguration'],
        AzureFirewallIPConfigurationResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      natRuleCollections: pulumi.decodeOptional(
        map['natRuleCollections'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallNatRuleCollectionResponse.fromMap,
        ),
      ),
      networkRuleCollections: pulumi.decodeOptional(
        map['networkRuleCollections'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallNetworkRuleCollectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        AzureFirewallSkuResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threatIntelMode: pulumi.decodeOptional(
        map['threatIntelMode'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualHub: pulumi.decodeNullableObject(
        map['virtualHub'],
        SubResourceResponse.fromMap,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
