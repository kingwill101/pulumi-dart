// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayPoliciesResultRuleSettingsDnsResolversIpv6({
  /// Specify the IPv6 address of the upstream resolver.
  required final pulumi.Input<String> ip,

  /// Specify a port number to use for the upstream resolver. Defaults to 53 if unspecified.
  required final pulumi.Input<int> port,

  /// Indicate whether to connect to this resolver over a private network. Must set when vnetId set.
  required final pulumi.Input<bool> routeThroughPrivateNetwork,

  /// Specify an optional virtual network for this resolver. Uses default virtual network id if omitted.
  required final pulumi.Input<String> vnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ip': ip,
      'port': port,
      'routeThroughPrivateNetwork': routeThroughPrivateNetwork,
      'vnetId': vnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      routeThroughPrivateNetwork: pulumi.decodeInput(
        map['routeThroughPrivateNetwork'],
        pulumi.decodeBool,
      ),
      vnetId: pulumi.decodeInput(map['vnetId'], pulumi.decodeString),
    );
  }
}
