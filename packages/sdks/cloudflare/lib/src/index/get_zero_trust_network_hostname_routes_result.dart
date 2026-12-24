// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustNetworkHostnameRoutesResult({
  /// An optional description of the hostname route.
  required final pulumi.Input<String> comment,

  /// Timestamp of when the resource was created.
  required final pulumi.Input<String> createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  required final pulumi.Input<String> deletedAt,

  /// The hostname of the route.
  required final pulumi.Input<String> hostname,

  /// The hostname route ID.
  required final pulumi.Input<String> id,

  /// The type of tunnel.
  /// Available values: "cfd*tunnel", "warp*connector", "warp", "magic", "ipSec", "gre", "cni".
  required final pulumi.Input<String> tunType,

  /// UUID of the tunnel.
  required final pulumi.Input<String> tunnelId,

  /// A user-friendly name for a tunnel.
  required final pulumi.Input<String> tunnelName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': comment,
      'createdAt': createdAt,
      'deletedAt': deletedAt,
      'hostname': hostname,
      'id': id,
      'tunType': tunType,
      'tunnelId': tunnelId,
      'tunnelName': tunnelName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      deletedAt: pulumi.decodeInput(map['deletedAt'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      tunType: pulumi.decodeInput(map['tunType'], pulumi.decodeString),
      tunnelId: pulumi.decodeInput(map['tunnelId'], pulumi.decodeString),
      tunnelName: pulumi.decodeInput(map['tunnelName'], pulumi.decodeString),
    );
  }
}
