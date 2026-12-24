// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExpressRouteCircuitPeeringIpv6MicrosoftPeering({
  /// The communities of Bgp Peering specified for microsoft peering.
  final pulumi.Input<List<String>?>? advertisedCommunities,

  /// A list of Advertised Public Prefixes.
  final pulumi.Input<List<String>?>? advertisedPublicPrefixes,

  /// The CustomerASN of the peering. Defaults to `0`.
  final pulumi.Input<int?>? customerAsn,

  /// The Routing Registry against which the AS number and prefixes are registered. For example: `ARIN`, `RIPE`, `AFRINIC` etc. Defaults to `NONE`.
  final pulumi.Input<String?>? routingRegistryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertisedCommunities': ?advertisedCommunities,
      'advertisedPublicPrefixes': ?advertisedPublicPrefixes,
      'customerAsn': ?customerAsn,
      'routingRegistryName': ?routingRegistryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advertisedCommunities: pulumi.decodeOptionalInput(
        map['advertisedCommunities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      advertisedPublicPrefixes: pulumi.decodeOptionalInput(
        map['advertisedPublicPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customerAsn: pulumi.decodeOptionalInput(
        map['customerAsn'],
        pulumi.decodeInt,
      ),
      routingRegistryName: pulumi.decodeOptionalInput(
        map['routingRegistryName'],
        pulumi.decodeString,
      ),
    );
  }
}
