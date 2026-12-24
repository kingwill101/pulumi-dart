// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VpnClientConnectionHealth properties.
class const VpnClientConnectionHealthResponse({
  /// List of allocated ip addresses to the connected p2s vpn clients.
  final pulumi.Input<List<String>?>? allocatedIpAddresses,

  /// Total of the Egress Bytes Transferred in this connection.
  required final pulumi.Input<double> totalEgressBytesTransferred,

  /// Total of the Ingress Bytes Transferred in this P2S Vpn connection.
  required final pulumi.Input<double> totalIngressBytesTransferred,

  /// The total of p2s vpn clients connected at this time to this P2SVpnGateway.
  final pulumi.Input<int?>? vpnClientConnectionsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedIpAddresses': ?allocatedIpAddresses,
      'totalEgressBytesTransferred': totalEgressBytesTransferred,
      'totalIngressBytesTransferred': totalIngressBytesTransferred,
      'vpnClientConnectionsCount': ?vpnClientConnectionsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedIpAddresses: pulumi.decodeOptionalInput(
        map['allocatedIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      totalEgressBytesTransferred: pulumi.decodeInput(
        map['totalEgressBytesTransferred'],
        pulumi.decodeNumber,
      ),
      totalIngressBytesTransferred: pulumi.decodeInput(
        map['totalIngressBytesTransferred'],
        pulumi.decodeNumber,
      ),
      vpnClientConnectionsCount: pulumi.decodeOptionalInput(
        map['vpnClientConnectionsCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
