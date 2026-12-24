// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dns_location_endpoints_doh.dart';
import 'zero_trust_dns_location_endpoints_dot.dart';
import 'zero_trust_dns_location_endpoints_ipv4.dart';
import 'zero_trust_dns_location_endpoints_ipv6.dart';

class const ZeroTrustDnsLocationEndpoints({
  required final pulumi.Input<ZeroTrustDnsLocationEndpointsDoh> doh,
  required final pulumi.Input<ZeroTrustDnsLocationEndpointsDot> dot,
  required final pulumi.Input<ZeroTrustDnsLocationEndpointsIpv4> ipv4,
  required final pulumi.Input<ZeroTrustDnsLocationEndpointsIpv6> ipv6,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doh':
          pulumi.Input.mapInputValue<
            ZeroTrustDnsLocationEndpointsDoh,
            Map<String, dynamic>
          >(doh, (value) => value.toMap()),
      'dot':
          pulumi.Input.mapInputValue<
            ZeroTrustDnsLocationEndpointsDot,
            Map<String, dynamic>
          >(dot, (value) => value.toMap()),
      'ipv4':
          pulumi.Input.mapInputValue<
            ZeroTrustDnsLocationEndpointsIpv4,
            Map<String, dynamic>
          >(ipv4, (value) => value.toMap()),
      'ipv6':
          pulumi.Input.mapInputValue<
            ZeroTrustDnsLocationEndpointsIpv6,
            Map<String, dynamic>
          >(ipv6, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doh: pulumi.decodeObjectInput(
        map['doh'],
        ZeroTrustDnsLocationEndpointsDoh.fromMap,
      ),
      dot: pulumi.decodeObjectInput(
        map['dot'],
        ZeroTrustDnsLocationEndpointsDot.fromMap,
      ),
      ipv4: pulumi.decodeObjectInput(
        map['ipv4'],
        ZeroTrustDnsLocationEndpointsIpv4.fromMap,
      ),
      ipv6: pulumi.decodeObjectInput(
        map['ipv6'],
        ZeroTrustDnsLocationEndpointsIpv6.fromMap,
      ),
    );
  }
}
