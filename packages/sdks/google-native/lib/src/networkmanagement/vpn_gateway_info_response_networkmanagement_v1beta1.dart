// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a Compute Engine VPN gateway.
class const VpnGatewayInfoResponseNetworkmanagementV1beta1({
  /// Name of a VPN gateway.
  required final pulumi.Input<String> displayName,

  /// IP address of the VPN gateway.
  required final pulumi.Input<String> ipAddress,

  /// URI of a Compute Engine network where the VPN gateway is configured.
  required final pulumi.Input<String> networkUri,

  /// Name of a Google Cloud region where this VPN gateway is configured.
  required final pulumi.Input<String> region,

  /// URI of a VPN gateway.
  required final pulumi.Input<String> uri,

  /// A VPN tunnel that is associated with this VPN gateway. There may be multiple VPN tunnels configured on a VPN gateway, and only the one relevant to the test is displayed.
  required final pulumi.Input<String> vpnTunnelUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'ipAddress': ipAddress,
      'networkUri': networkUri,
      'region': region,
      'uri': uri,
      'vpnTunnelUri': vpnTunnelUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      networkUri: pulumi.decodeInput(map['networkUri'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      vpnTunnelUri: pulumi.decodeInput(
        map['vpnTunnelUri'],
        pulumi.decodeString,
      ),
    );
  }
}
