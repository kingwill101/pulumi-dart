// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkPeeringConnectionsOdbPeeringConnection({
  /// ARN for the ODB network peering connection.
  required final pulumi.Input<String> arn,

  /// Display name of the ODB network peering connection.
  required final pulumi.Input<String> displayName,

  /// Unique identifier of the ODB network peering connection.
  required final pulumi.Input<String> id,

  /// ARN of the ODB network peering connection.
  required final pulumi.Input<String> odbNetworkArn,

  /// ARN of the peer network peering connection.
  required final pulumi.Input<String> peerNetworkArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'displayName': displayName,
      'id': id,
      'odbNetworkArn': odbNetworkArn,
      'peerNetworkArn': peerNetworkArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      odbNetworkArn: pulumi.decodeInput(
        map['odbNetworkArn'],
        pulumi.decodeString,
      ),
      peerNetworkArn: pulumi.decodeInput(
        map['peerNetworkArn'],
        pulumi.decodeString,
      ),
    );
  }
}
