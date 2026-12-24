// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkManagerIpamPool.
class const GetNetworkManagerIpamPoolResult({
  /// A list of IPv4 or IPv6 IP address prefixes assigned to the Network Manager IPAM Pool.
  final List<String>? addressPrefixes,

  /// The description of the Network Manager IPAM Pool.
  final String? description,

  /// The display name of the Network Manager IPAM Pool.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Network Manager IPAM Pool exists.
  final String? location,
  final String? name,
  final String? networkManagerId,

  /// The name of the parent IPAM Pool.
  final String? parentPoolName,

  /// A mapping of tags assigned to the Network Manager IPAM Pool.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': ?addressPrefixes,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkManagerId': ?networkManagerId,
      'parentPoolName': ?parentPoolName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeOptional(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeOptional(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
      parentPoolName: pulumi.decodeOptional(
        map['parentPoolName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
