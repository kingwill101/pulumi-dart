// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_firewall_application_rule_collection.dart';
import 'azure_firewall_autoscale_configuration.dart';
import 'azure_firewall_ipconfiguration.dart';
import 'azure_firewall_nat_rule_collection.dart';
import 'azure_firewall_network_rule_collection.dart';
import 'azure_firewall_sku.dart';
import 'hub_ipaddresses.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_azure_firewall_args_doc}
/// The set of arguments for AzureFirewall.
/// {@endtemplate}
/// {@macro pulumi_network_azure_firewall_args_doc}
class const AzureFirewallArgs({
  /// The additional properties used to further config this azure firewall.
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// Collection of application rule collections used by Azure Firewall.
  final pulumi.Input<List<AzureFirewallApplicationRuleCollection>?>?
  applicationRuleCollections,

  /// Properties to provide a custom autoscale configuration to this azure firewall.
  final pulumi.Input<AzureFirewallAutoscaleConfiguration?>?
  autoscaleConfiguration,

  /// The name of the Azure Firewall.
  final pulumi.Input<String?>? azureFirewallName,

  /// The firewallPolicy associated with this azure firewall.
  final pulumi.Input<SubResource?>? firewallPolicy,

  /// IP addresses associated with AzureFirewall.
  final pulumi.Input<HubIPAddresses?>? hubIPAddresses,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// IP configuration of the Azure Firewall resource.
  final pulumi.Input<List<AzureFirewallIPConfiguration>?>? ipConfigurations,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// IP configuration of the Azure Firewall used for management traffic.
  final pulumi.Input<AzureFirewallIPConfiguration?>? managementIpConfiguration,

  /// Collection of NAT rule collections used by Azure Firewall.
  final pulumi.Input<List<AzureFirewallNatRuleCollection>?>? natRuleCollections,

  /// Collection of network rule collections used by Azure Firewall.
  final pulumi.Input<List<AzureFirewallNetworkRuleCollection>?>?
  networkRuleCollections,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The Azure Firewall Resource SKU.
  final pulumi.Input<AzureFirewallSku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The operation mode for Threat Intelligence.
  final pulumi.Input<dynamic>? threatIntelMode,

  /// The virtualHub to which the firewall belongs.
  final pulumi.Input<SubResource?>? virtualHub,

  /// A list of availability zones denoting where the resource needs to come from.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'applicationRuleCollections':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureFirewallApplicationRuleCollection>,
            List<Map<String, dynamic>>
          >(
            applicationRuleCollections,
            (value) =>
                pulumi.Input.encodeList<
                  AzureFirewallApplicationRuleCollection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoscaleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFirewallAutoscaleConfiguration,
            Map<String, dynamic>
          >(autoscaleConfiguration, (value) => value.toMap()),
      'azureFirewallName': ?azureFirewallName,
      'firewallPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(firewallPolicy, (value) => value.toMap()),
      'hubIPAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            HubIPAddresses,
            Map<String, dynamic>
          >(hubIPAddresses, (value) => value.toMap()),
      'id': ?id,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureFirewallIPConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AzureFirewallIPConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'managementIpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFirewallIPConfiguration,
            Map<String, dynamic>
          >(managementIpConfiguration, (value) => value.toMap()),
      'natRuleCollections':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureFirewallNatRuleCollection>,
            List<Map<String, dynamic>>
          >(
            natRuleCollections,
            (value) =>
                pulumi.Input.encodeList<
                  AzureFirewallNatRuleCollection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkRuleCollections':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureFirewallNetworkRuleCollection>,
            List<Map<String, dynamic>>
          >(
            networkRuleCollections,
            (value) =>
                pulumi.Input.encodeList<
                  AzureFirewallNetworkRuleCollection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFirewallSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'threatIntelMode': ?threatIntelMode,
      'virtualHub':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(virtualHub, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      applicationRuleCollections: pulumi.decodeOptionalInput(
        map['applicationRuleCollections'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallApplicationRuleCollection.fromMap,
        ),
      ),
      autoscaleConfiguration: pulumi.decodeOptionalObjectInput(
        map['autoscaleConfiguration'],
        AzureFirewallAutoscaleConfiguration.fromMap,
      ),
      azureFirewallName: pulumi.decodeOptionalInput(
        map['azureFirewallName'],
        pulumi.decodeString,
      ),
      firewallPolicy: pulumi.decodeOptionalObjectInput(
        map['firewallPolicy'],
        SubResource.fromMap,
      ),
      hubIPAddresses: pulumi.decodeOptionalObjectInput(
        map['hubIPAddresses'],
        HubIPAddresses.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallIPConfiguration.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementIpConfiguration: pulumi.decodeOptionalObjectInput(
        map['managementIpConfiguration'],
        AzureFirewallIPConfiguration.fromMap,
      ),
      natRuleCollections: pulumi.decodeOptionalInput(
        map['natRuleCollections'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallNatRuleCollection.fromMap,
        ),
      ),
      networkRuleCollections: pulumi.decodeOptionalInput(
        map['networkRuleCollections'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureFirewallNetworkRuleCollection.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        AzureFirewallSku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threatIntelMode: pulumi.decodeOptionalInput(
        map['threatIntelMode'],
        (value) => value,
      ),
      virtualHub: pulumi.decodeOptionalObjectInput(
        map['virtualHub'],
        SubResource.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
