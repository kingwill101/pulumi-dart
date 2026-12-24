// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustConnectivitySettings resources.
class const ZeroTrustConnectivitySettingsState({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,

  /// A flag to enable the ICMP proxy for the account network.
  final pulumi.Input<bool?>? icmpProxyEnabled,

  /// A flag to enable WARP to WARP traffic.
  final pulumi.Input<bool?>? offrampWarpEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'icmpProxyEnabled': ?icmpProxyEnabled,
      'offrampWarpEnabled': ?offrampWarpEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      icmpProxyEnabled: pulumi.decodeOptionalInput(
        map['icmpProxyEnabled'],
        pulumi.decodeBool,
      ),
      offrampWarpEnabled: pulumi.decodeOptionalInput(
        map['offrampWarpEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
