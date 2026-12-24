// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BGP peer status details.
class const BgpPeerStatusResponse({
  /// The autonomous system number of the remote BGP peer.
  required final pulumi.Input<double> asn,

  /// For how long the peering has been up.
  required final pulumi.Input<String> connectedDuration,

  /// The virtual network gateway's local address.
  required final pulumi.Input<String> localAddress,

  /// The number of BGP messages received.
  required final pulumi.Input<double> messagesReceived,

  /// The number of BGP messages sent.
  required final pulumi.Input<double> messagesSent,

  /// The remote BGP peer.
  required final pulumi.Input<String> neighbor,

  /// The number of routes learned from this peer.
  required final pulumi.Input<double> routesReceived,

  /// The BGP peer state.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': asn,
      'connectedDuration': connectedDuration,
      'localAddress': localAddress,
      'messagesReceived': messagesReceived,
      'messagesSent': messagesSent,
      'neighbor': neighbor,
      'routesReceived': routesReceived,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeNumber),
      connectedDuration: pulumi.decodeInput(
        map['connectedDuration'],
        pulumi.decodeString,
      ),
      localAddress: pulumi.decodeInput(
        map['localAddress'],
        pulumi.decodeString,
      ),
      messagesReceived: pulumi.decodeInput(
        map['messagesReceived'],
        pulumi.decodeNumber,
      ),
      messagesSent: pulumi.decodeInput(
        map['messagesSent'],
        pulumi.decodeNumber,
      ),
      neighbor: pulumi.decodeInput(map['neighbor'], pulumi.decodeString),
      routesReceived: pulumi.decodeInput(
        map['routesReceived'],
        pulumi.decodeNumber,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
