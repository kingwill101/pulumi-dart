// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayPoliciesResultRuleSettingsEgress({
  /// Specify the IPv4 address to use for egress.
  required final pulumi.Input<String> ipv4,

  /// Specify the fallback IPv4 address to use for egress when the primary IPv4 fails. Set '0.0.0.0' to indicate local egress via WARP IPs.
  required final pulumi.Input<String> ipv4Fallback,

  /// Specify the IPv6 range to use for egress.
  required final pulumi.Input<String> ipv6,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4': ipv4,
      'ipv4Fallback': ipv4Fallback,
      'ipv6': ipv6,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4: pulumi.decodeInput(map['ipv4'], pulumi.decodeString),
      ipv4Fallback: pulumi.decodeInput(
        map['ipv4Fallback'],
        pulumi.decodeString,
      ),
      ipv6: pulumi.decodeInput(map['ipv6'], pulumi.decodeString),
    );
  }
}
