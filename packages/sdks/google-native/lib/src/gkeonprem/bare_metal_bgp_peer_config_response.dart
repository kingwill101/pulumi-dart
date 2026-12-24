// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BareMetalBgpPeerConfig represents configuration parameters for a Border Gateway Protocol (BGP) peer.
class const BareMetalBgpPeerConfigResponse({
  /// BGP autonomous system number (ASN) for the network that contains the external peer device.
  required final pulumi.Input<String> asn,

  /// The IP address of the control plane node that connects to the external peer. If you don't specify any control plane nodes, all control plane nodes can connect to the external peer. If you specify one or more IP addresses, only the nodes specified participate in peering sessions.
  required final pulumi.Input<List<String>> controlPlaneNodes,

  /// The IP address of the external peer device.
  required final pulumi.Input<String> ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': asn,
      'controlPlaneNodes': controlPlaneNodes,
      'ipAddress': ipAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeString),
      controlPlaneNodes: pulumi.decodeInput(
        map['controlPlaneNodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
    );
  }
}
