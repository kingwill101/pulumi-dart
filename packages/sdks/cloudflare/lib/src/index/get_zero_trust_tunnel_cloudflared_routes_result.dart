// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustTunnelCloudflaredRoutesResult({
  /// Optional remark describing the route.
  required final pulumi.Input<String> comment,

  /// Timestamp of when the resource was created.
  required final pulumi.Input<String> createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  required final pulumi.Input<String> deletedAt,

  /// UUID of the route.
  required final pulumi.Input<String> id,

  /// The private IPv4 or IPv6 range connected by the route, in CIDR notation.
  required final pulumi.Input<String> network,

  /// The type of tunnel.
  /// Available values: "cfd*tunnel", "warp*connector", "warp", "magic", "ipSec", "gre", "cni".
  required final pulumi.Input<String> tunType,

  /// UUID of the tunnel.
  required final pulumi.Input<String> tunnelId,

  /// A user-friendly name for a tunnel.
  required final pulumi.Input<String> tunnelName,

  /// UUID of the virtual network.
  required final pulumi.Input<String> virtualNetworkId,

  /// A user-friendly name for the virtual network.
  required final pulumi.Input<String> virtualNetworkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': comment,
      'createdAt': createdAt,
      'deletedAt': deletedAt,
      'id': id,
      'network': network,
      'tunType': tunType,
      'tunnelId': tunnelId,
      'tunnelName': tunnelName,
      'virtualNetworkId': virtualNetworkId,
      'virtualNetworkName': virtualNetworkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      deletedAt: pulumi.decodeInput(map['deletedAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      tunType: pulumi.decodeInput(map['tunType'], pulumi.decodeString),
      tunnelId: pulumi.decodeInput(map['tunnelId'], pulumi.decodeString),
      tunnelName: pulumi.decodeInput(map['tunnelName'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
      virtualNetworkName: pulumi.decodeInput(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
    );
  }
}
