// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gateway routing details.
class const GatewayRouteResponse({
  /// The route's AS path sequence.
  required final pulumi.Input<String> asPath,

  /// The gateway's local address.
  required final pulumi.Input<String> localAddress,

  /// The route's network prefix.
  required final pulumi.Input<String> network,

  /// The route's next hop.
  required final pulumi.Input<String> nextHop,

  /// The source this route was learned from.
  required final pulumi.Input<String> origin,

  /// The peer this route was learned from.
  required final pulumi.Input<String> sourcePeer,

  /// The route's weight.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asPath': asPath,
      'localAddress': localAddress,
      'network': network,
      'nextHop': nextHop,
      'origin': origin,
      'sourcePeer': sourcePeer,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asPath: pulumi.decodeInput(map['asPath'], pulumi.decodeString),
      localAddress: pulumi.decodeInput(
        map['localAddress'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      nextHop: pulumi.decodeInput(map['nextHop'], pulumi.decodeString),
      origin: pulumi.decodeInput(map['origin'], pulumi.decodeString),
      sourcePeer: pulumi.decodeInput(map['sourcePeer'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
