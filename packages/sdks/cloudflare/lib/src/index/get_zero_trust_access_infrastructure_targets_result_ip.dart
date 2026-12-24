// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_infrastructure_targets_result_ip_ipv4.dart';
import 'get_zero_trust_access_infrastructure_targets_result_ip_ipv6.dart';

class const GetZeroTrustAccessInfrastructureTargetsResultIp({
  /// The target's IPv4 address
  required final pulumi.Input<
    GetZeroTrustAccessInfrastructureTargetsResultIpIpv4
  >
  ipv4,

  /// The target's IPv6 address
  required final pulumi.Input<
    GetZeroTrustAccessInfrastructureTargetsResultIpIpv6
  >
  ipv6,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessInfrastructureTargetsResultIpIpv4,
            Map<String, dynamic>
          >(ipv4, (value) => value.toMap()),
      'ipv6':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessInfrastructureTargetsResultIpIpv6,
            Map<String, dynamic>
          >(ipv6, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4: pulumi.decodeObjectInput(
        map['ipv4'],
        GetZeroTrustAccessInfrastructureTargetsResultIpIpv4.fromMap,
      ),
      ipv6: pulumi.decodeObjectInput(
        map['ipv6'],
        GetZeroTrustAccessInfrastructureTargetsResultIpIpv6.fromMap,
      ),
    );
  }
}
