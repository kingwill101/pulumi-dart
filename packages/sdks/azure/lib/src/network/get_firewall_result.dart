// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_ip_configuration.dart';
import 'get_firewall_management_ip_configuration.dart';
import 'get_firewall_virtual_hub.dart';

/// Result data returned by getFirewall.
class const GetFirewallResult({
  /// Whether DNS proxy is enabled. It will forward DNS requests to the DNS servers when it is `true`.
  final bool? dnsProxyEnabled,

  /// The list of DNS servers that the Azure Firewall will direct DNS traffic to for name resolution.
  final List<String>? dnsServers,

  /// The ID of the Firewall Policy applied to the Azure Firewall.
  final String? firewallPolicyId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `ipConfiguration` block as defined below.
  final List<GetFirewallIpConfiguration>? ipConfigurations,

  /// The Azure location where the Azure Firewall exists.
  final String? location,

  /// A `managementIpConfiguration` block as defined below, which allows force-tunnelling of traffic to be performed by the firewall.
  final List<GetFirewallManagementIpConfiguration>? managementIpConfigurations,
  final String? name,
  final String? resourceGroupName,

  /// The SKU name of the Azure Firewall.
  final String? skuName,

  /// The SKU tier of the Azure Firewall.
  final String? skuTier,

  /// A mapping of tags assigned to the Azure Firewall.
  final Map<String, String>? tags,

  /// The operation mode for threat intelligence-based filtering.
  final String? threatIntelMode,

  /// A `virtualHub` block as defined below.
  final List<GetFirewallVirtualHub>? virtualHubs,

  /// A list of Availability Zones in which this Azure Firewall is located.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsProxyEnabled': ?dnsProxyEnabled,
      'dnsServers': ?dnsServers,
      'firewallPolicyId': ?firewallPolicyId,
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFirewallIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'managementIpConfigurations': ?switch (managementIpConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFirewallManagementIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'skuTier': ?skuTier,
      'tags': ?tags,
      'threatIntelMode': ?threatIntelMode,
      'virtualHubs': ?switch (virtualHubs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFirewallVirtualHub, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsProxyEnabled: pulumi.decodeOptional(
        map['dnsProxyEnabled'],
        pulumi.decodeBool,
      ),
      dnsServers: pulumi.decodeOptional(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      firewallPolicyId: pulumi.decodeOptional(
        map['firewallPolicyId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, GetFirewallIpConfiguration.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementIpConfigurations: pulumi.decodeOptional(
        map['managementIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallManagementIpConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      skuTier: pulumi.decodeOptional(map['skuTier'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threatIntelMode: pulumi.decodeOptional(
        map['threatIntelMode'],
        pulumi.decodeString,
      ),
      virtualHubs: pulumi.decodeOptional(
        map['virtualHubs'],
        (value) =>
            pulumi.decodeObjectList(value, GetFirewallVirtualHub.fromMap),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
