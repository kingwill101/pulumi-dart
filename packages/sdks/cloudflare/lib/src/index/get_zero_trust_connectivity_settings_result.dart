// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustConnectivitySettings.
class const GetZeroTrustConnectivitySettingsResult({
  /// Cloudflare account ID
  final String? accountId,

  /// A flag to enable the ICMP proxy for the account network.
  final bool? icmpProxyEnabled,

  /// Cloudflare account ID
  final String? id,

  /// A flag to enable WARP to WARP traffic.
  final bool? offrampWarpEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'icmpProxyEnabled': ?icmpProxyEnabled,
      'id': ?id,
      'offrampWarpEnabled': ?offrampWarpEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      icmpProxyEnabled: pulumi.decodeOptional(
        map['icmpProxyEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      offrampWarpEnabled: pulumi.decodeOptional(
        map['offrampWarpEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
