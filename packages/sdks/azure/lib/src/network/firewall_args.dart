// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_ip_configuration.dart';
import 'firewall_management_ip_configuration.dart';
import 'firewall_virtual_hub.dart';

/// {@template pulumi_network_firewall_firewall_args_doc}
/// The set of arguments for Firewall.
/// {@endtemplate}
/// {@macro pulumi_network_firewall_firewall_args_doc}
class const FirewallArgs({
  /// Whether DNS proxy is enabled. It will forward DNS requests to the DNS servers when set to `true`. It will be set to `true` if `dnsServers` provided with a not empty list.
  final pulumi.Input<bool?>? dnsProxyEnabled,

  /// A list of DNS servers that the Azure Firewall will direct DNS traffic to the for name resolution.
  final pulumi.Input<List<String>?>? dnsServers,

  /// The ID of the Firewall Policy applied to this Firewall.
  final pulumi.Input<String?>? firewallPolicyId,

  /// An `ipConfiguration` block as documented below.
  final pulumi.Input<List<FirewallIpConfiguration>?>? ipConfigurations,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `managementIpConfiguration` block as documented below, which allows force-tunnelling of traffic to be performed by the firewall. Adding or removing this block or changing the `subnetId` in an existing block forces a new resource to be created. Changing this forces a new resource to be created.
  final pulumi.Input<FirewallManagementIpConfiguration?>?
  managementIpConfiguration,

  /// Specifies the name of the Firewall. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A list of SNAT private CIDR IP ranges, or the special string `IANAPrivateRanges`, which indicates Azure Firewall does not SNAT when the destination IP address is a private range per IANA RFC 1918.
  final pulumi.Input<List<String>?>? privateIpRanges,

  /// The name of the resource group in which to create the resource. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// SKU name of the Firewall. Possible values are `AZFW_Hub` and `AZFW_VNet`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> skuName,

  /// SKU tier of the Firewall. Possible values are `Premium`, `Standard` and `Basic`.
  required final pulumi.Input<String> skuTier,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The operation mode for threat intelligence-based filtering. Possible values are: `Off`, `Alert` and `Deny`. Defaults to `Alert`.
  final pulumi.Input<String?>? threatIntelMode,

  /// A `virtualHub` block as documented below.
  final pulumi.Input<FirewallVirtualHub?>? virtualHub,

  /// Specifies a list of Availability Zones in which this Azure Firewall should be located. Changing this forces a new Azure Firewall to be created.
  ///
  /// &gt; **Note:** Availability Zones are [only supported in several regions at this time](https://docs.microsoft.com/azure/availability-zones/az-overview).
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsProxyEnabled': ?dnsProxyEnabled,
      'dnsServers': ?dnsServers,
      'firewallPolicyId': ?firewallPolicyId,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'managementIpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallManagementIpConfiguration,
            Map<String, dynamic>
          >(managementIpConfiguration, (value) => value.toMap()),
      'name': ?name,
      'privateIpRanges': ?privateIpRanges,
      'resourceGroupName': resourceGroupName,
      'skuName': skuName,
      'skuTier': skuTier,
      'tags': ?tags,
      'threatIntelMode': ?threatIntelMode,
      'virtualHub':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallVirtualHub,
            Map<String, dynamic>
          >(virtualHub, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsProxyEnabled: pulumi.decodeOptionalInput(
        map['dnsProxyEnabled'],
        pulumi.decodeBool,
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      firewallPolicyId: pulumi.decodeOptionalInput(
        map['firewallPolicyId'],
        pulumi.decodeString,
      ),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, FirewallIpConfiguration.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementIpConfiguration: pulumi.decodeOptionalObjectInput(
        map['managementIpConfiguration'],
        FirewallManagementIpConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIpRanges: pulumi.decodeOptionalInput(
        map['privateIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      skuTier: pulumi.decodeInput(map['skuTier'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threatIntelMode: pulumi.decodeOptionalInput(
        map['threatIntelMode'],
        pulumi.decodeString,
      ),
      virtualHub: pulumi.decodeOptionalObjectInput(
        map['virtualHub'],
        FirewallVirtualHub.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
