// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_infrastructure_target_ip_ipv4.dart';
import 'zero_trust_access_infrastructure_target_ip_ipv6.dart';

class const ZeroTrustAccessInfrastructureTargetIp({
  /// The target's IPv4 address
  final pulumi.Input<ZeroTrustAccessInfrastructureTargetIpIpv4?>? ipv4,

  /// The target's IPv6 address
  final pulumi.Input<ZeroTrustAccessInfrastructureTargetIpIpv6?>? ipv6,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessInfrastructureTargetIpIpv4,
            Map<String, dynamic>
          >(ipv4, (value) => value.toMap()),
      'ipv6':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessInfrastructureTargetIpIpv6,
            Map<String, dynamic>
          >(ipv6, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4: pulumi.decodeOptionalObjectInput(
        map['ipv4'],
        ZeroTrustAccessInfrastructureTargetIpIpv4.fromMap,
      ),
      ipv6: pulumi.decodeOptionalObjectInput(
        map['ipv6'],
        ZeroTrustAccessInfrastructureTargetIpIpv6.fromMap,
      ),
    );
  }
}
