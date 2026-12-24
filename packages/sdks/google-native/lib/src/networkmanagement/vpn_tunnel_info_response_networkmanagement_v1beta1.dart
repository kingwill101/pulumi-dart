// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a Compute Engine VPN tunnel.
class const VpnTunnelInfoResponseNetworkmanagementV1beta1({
  /// Name of a VPN tunnel.
  required final pulumi.Input<String> displayName,

  /// URI of a Compute Engine network where the VPN tunnel is configured.
  required final pulumi.Input<String> networkUri,

  /// Name of a Google Cloud region where this VPN tunnel is configured.
  required final pulumi.Input<String> region,

  /// URI of a VPN gateway at remote end of the tunnel.
  required final pulumi.Input<String> remoteGateway,

  /// Remote VPN gateway's IP address.
  required final pulumi.Input<String> remoteGatewayIp,

  /// Type of the routing policy.
  required final pulumi.Input<String> routingType,

  /// URI of the VPN gateway at local end of the tunnel.
  required final pulumi.Input<String> sourceGateway,

  /// Local VPN gateway's IP address.
  required final pulumi.Input<String> sourceGatewayIp,

  /// URI of a VPN tunnel.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'networkUri': networkUri,
      'region': region,
      'remoteGateway': remoteGateway,
      'remoteGatewayIp': remoteGatewayIp,
      'routingType': routingType,
      'sourceGateway': sourceGateway,
      'sourceGatewayIp': sourceGatewayIp,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      networkUri: pulumi.decodeInput(map['networkUri'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      remoteGateway: pulumi.decodeInput(
        map['remoteGateway'],
        pulumi.decodeString,
      ),
      remoteGatewayIp: pulumi.decodeInput(
        map['remoteGatewayIp'],
        pulumi.decodeString,
      ),
      routingType: pulumi.decodeInput(map['routingType'], pulumi.decodeString),
      sourceGateway: pulumi.decodeInput(
        map['sourceGateway'],
        pulumi.decodeString,
      ),
      sourceGatewayIp: pulumi.decodeInput(
        map['sourceGatewayIp'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
