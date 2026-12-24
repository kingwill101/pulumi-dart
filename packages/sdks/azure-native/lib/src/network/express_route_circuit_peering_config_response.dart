// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the peering configuration.
class const ExpressRouteCircuitPeeringConfigResponse({
  /// The communities of bgp peering. Specified for microsoft peering.
  final pulumi.Input<List<String>?>? advertisedCommunities,

  /// The reference to AdvertisedPublicPrefixes.
  final pulumi.Input<List<String>?>? advertisedPublicPrefixes,

  /// The advertised public prefix state of the Peering resource.
  required final pulumi.Input<String> advertisedPublicPrefixesState,

  /// The CustomerASN of the peering.
  final pulumi.Input<int?>? customerASN,

  /// The legacy mode of the peering.
  final pulumi.Input<int?>? legacyMode,

  /// The RoutingRegistryName of the configuration.
  final pulumi.Input<String?>? routingRegistryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertisedCommunities': ?advertisedCommunities,
      'advertisedPublicPrefixes': ?advertisedPublicPrefixes,
      'advertisedPublicPrefixesState': advertisedPublicPrefixesState,
      'customerASN': ?customerASN,
      'legacyMode': ?legacyMode,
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
      advertisedPublicPrefixesState: pulumi.decodeInput(
        map['advertisedPublicPrefixesState'],
        pulumi.decodeString,
      ),
      customerASN: pulumi.decodeOptionalInput(
        map['customerASN'],
        pulumi.decodeInt,
      ),
      legacyMode: pulumi.decodeOptionalInput(
        map['legacyMode'],
        pulumi.decodeInt,
      ),
      routingRegistryName: pulumi.decodeOptionalInput(
        map['routingRegistryName'],
        pulumi.decodeString,
      ),
    );
  }
}
