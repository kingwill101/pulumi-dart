// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The interface for the external VPN gateway.
class const ExternalVpnGatewayInterfaceResponseComputeV1({
  /// IP address of the interface in the external VPN gateway. Only IPv4 is supported. This IP address can be either from your on-premise gateway or another Cloud provider's VPN gateway, it cannot be an IP address from Google Compute Engine.
  required final pulumi.Input<String> ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddress': ipAddress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
    );
  }
}
