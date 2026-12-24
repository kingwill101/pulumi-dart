// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_express_route_circuit_connection_express_route_circuit_connection_args_doc}
/// The set of arguments for ExpressRouteCircuitConnection.
/// {@endtemplate}
/// {@macro pulumi_network_express_route_circuit_connection_express_route_circuit_connection_args_doc}
class const ExpressRouteCircuitConnectionArgs({
  /// The IPv4 address space from which to allocate customer address for global reach. Changing this forces a new Express Route Circuit Connection to be created.
  required final pulumi.Input<String> addressPrefixIpv4,

  /// The IPv6 address space from which to allocate customer addresses for global reach.
  ///
  /// &gt; **Note:** `addressPrefixIpv6` cannot be set when ExpressRoute Circuit Connection with ExpressRoute Circuit based on ExpressRoute Port.
  final pulumi.Input<String?>? addressPrefixIpv6,

  /// The authorization key which is associated with the Express Route Circuit Connection.
  final pulumi.Input<String?>? authorizationKey,

  /// The name which should be used for this Express Route Circuit Connection. Changing this forces a new Express Route Circuit Connection to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the peered Express Route Circuit Private Peering. Changing this forces a new Express Route Circuit Connection to be created.
  required final pulumi.Input<String> peerPeeringId,

  /// The ID of the Express Route Circuit Private Peering that this Express Route Circuit Connection connects with. Changing this forces a new Express Route Circuit Connection to be created.
  required final pulumi.Input<String> peeringId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixIpv4': addressPrefixIpv4,
      'addressPrefixIpv6': ?addressPrefixIpv6,
      'authorizationKey': ?authorizationKey,
      'name': ?name,
      'peerPeeringId': peerPeeringId,
      'peeringId': peeringId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixIpv4: pulumi.decodeInput(
        map['addressPrefixIpv4'],
        pulumi.decodeString,
      ),
      addressPrefixIpv6: pulumi.decodeOptionalInput(
        map['addressPrefixIpv6'],
        pulumi.decodeString,
      ),
      authorizationKey: pulumi.decodeOptionalInput(
        map['authorizationKey'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerPeeringId: pulumi.decodeInput(
        map['peerPeeringId'],
        pulumi.decodeString,
      ),
      peeringId: pulumi.decodeInput(map['peeringId'], pulumi.decodeString),
    );
  }
}
