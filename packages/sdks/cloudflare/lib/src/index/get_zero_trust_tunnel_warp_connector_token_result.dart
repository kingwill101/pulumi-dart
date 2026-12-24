// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustTunnelWarpConnectorToken.
class const GetZeroTrustTunnelWarpConnectorTokenResult({
  /// Cloudflare account ID
  final String? accountId,

  /// The Tunnel Token is used as a mechanism to authenticate the operation of a tunnel.
  final String? token,

  /// UUID of the tunnel.
  final String? tunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'token': ?token,
      'tunnelId': ?tunnelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      token: pulumi.decodeOptional(map['token'], pulumi.decodeString),
      tunnelId: pulumi.decodeOptional(map['tunnelId'], pulumi.decodeString),
    );
  }
}
