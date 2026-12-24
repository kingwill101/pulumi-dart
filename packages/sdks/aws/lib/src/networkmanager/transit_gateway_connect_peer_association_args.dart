// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_transit_gateway_connect_peer_association_transit_gateway_connect_peer_association_args_doc}
/// The set of arguments for TransitGatewayConnectPeerAssociation.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_transit_gateway_connect_peer_association_transit_gateway_connect_peer_association_args_doc}
class const TransitGatewayConnectPeerAssociationArgs({
  /// ID of the device.
  required final pulumi.Input<String> deviceId,

  /// ID of the global network.
  required final pulumi.Input<String> globalNetworkId,

  /// ID of the link.
  final pulumi.Input<String?>? linkId,

  /// ARN of the Connect peer.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> transitGatewayConnectPeerArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceId': deviceId,
      'globalNetworkId': globalNetworkId,
      'linkId': ?linkId,
      'transitGatewayConnectPeerArn': transitGatewayConnectPeerArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceId: pulumi.decodeInput(map['deviceId'], pulumi.decodeString),
      globalNetworkId: pulumi.decodeInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      linkId: pulumi.decodeOptionalInput(map['linkId'], pulumi.decodeString),
      transitGatewayConnectPeerArn: pulumi.decodeInput(
        map['transitGatewayConnectPeerArn'],
        pulumi.decodeString,
      ),
    );
  }
}
