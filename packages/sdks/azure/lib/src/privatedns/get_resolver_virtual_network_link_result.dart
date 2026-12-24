// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResolverVirtualNetworkLink.
class const GetResolverVirtualNetworkLinkResult({
  final String? dnsForwardingRulesetId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The metadata attached to the Private DNS Resolver Virtual Network Link.
  final Map<String, String>? metadata,
  final String? name,

  /// The ID of the Virtual Network that is linked to the Private DNS Resolver Virtual Network Link.
  final String? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsForwardingRulesetId': ?dnsForwardingRulesetId,
      'id': ?id,
      'metadata': ?metadata,
      'name': ?name,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsForwardingRulesetId: pulumi.decodeOptional(
        map['dnsForwardingRulesetId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeOptional(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
