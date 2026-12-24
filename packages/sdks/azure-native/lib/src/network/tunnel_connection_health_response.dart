// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VirtualNetworkGatewayConnection properties.
class const TunnelConnectionHealthResponse({
  /// Virtual Network Gateway connection status.
  required final pulumi.Input<String> connectionStatus,

  /// The Egress Bytes Transferred in this connection.
  required final pulumi.Input<double> egressBytesTransferred,

  /// The Ingress Bytes Transferred in this connection.
  required final pulumi.Input<double> ingressBytesTransferred,

  /// The time at which connection was established in Utc format.
  required final pulumi.Input<String> lastConnectionEstablishedUtcTime,

  /// Tunnel name.
  required final pulumi.Input<String> tunnel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionStatus': connectionStatus,
      'egressBytesTransferred': egressBytesTransferred,
      'ingressBytesTransferred': ingressBytesTransferred,
      'lastConnectionEstablishedUtcTime': lastConnectionEstablishedUtcTime,
      'tunnel': tunnel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionStatus: pulumi.decodeInput(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      egressBytesTransferred: pulumi.decodeInput(
        map['egressBytesTransferred'],
        pulumi.decodeNumber,
      ),
      ingressBytesTransferred: pulumi.decodeInput(
        map['ingressBytesTransferred'],
        pulumi.decodeNumber,
      ),
      lastConnectionEstablishedUtcTime: pulumi.decodeInput(
        map['lastConnectionEstablishedUtcTime'],
        pulumi.decodeString,
      ),
      tunnel: pulumi.decodeInput(map['tunnel'], pulumi.decodeString),
    );
  }
}
