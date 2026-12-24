// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVirtualNetwork.
class const GetVirtualNetworkResult({
  /// The list of address spaces used by the virtual network.
  final List<String>? addressSpaces,

  /// The list of DNS servers used by the virtual network.
  final List<String>? dnsServers,

  /// The GUID of the virtual network.
  final String? guid,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Location of the virtual network.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The list of name of the subnets that are attached to this virtual network.
  final List<String>? subnets,

  /// A mapping of tags to assigned to the resource.
  final Map<String, String>? tags,

  /// A mapping of name - virtual network id of the virtual network peerings.
  final Map<String, String>? vnetPeerings,

  /// A list of virtual network peerings IP addresses.
  final List<String>? vnetPeeringsAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpaces': ?addressSpaces,
      'dnsServers': ?dnsServers,
      'guid': ?guid,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'subnets': ?subnets,
      'tags': ?tags,
      'vnetPeerings': ?vnetPeerings,
      'vnetPeeringsAddresses': ?vnetPeeringsAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpaces: pulumi.decodeOptional(
        map['addressSpaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsServers: pulumi.decodeOptional(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      guid: pulumi.decodeOptional(map['guid'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vnetPeerings: pulumi.decodeOptional(
        map['vnetPeerings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vnetPeeringsAddresses: pulumi.decodeOptional(
        map['vnetPeeringsAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
