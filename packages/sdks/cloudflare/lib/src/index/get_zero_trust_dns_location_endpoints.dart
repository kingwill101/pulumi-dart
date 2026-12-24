// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dns_location_endpoints_doh.dart';
import 'get_zero_trust_dns_location_endpoints_dot.dart';
import 'get_zero_trust_dns_location_endpoints_ipv4.dart';
import 'get_zero_trust_dns_location_endpoints_ipv6.dart';

class const GetZeroTrustDnsLocationEndpoints({
  required final pulumi.Input<GetZeroTrustDnsLocationEndpointsDoh> doh,
  required final pulumi.Input<GetZeroTrustDnsLocationEndpointsDot> dot,
  required final pulumi.Input<GetZeroTrustDnsLocationEndpointsIpv4> ipv4,
  required final pulumi.Input<GetZeroTrustDnsLocationEndpointsIpv6> ipv6,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doh':
          pulumi.Input.mapInputValue<
            GetZeroTrustDnsLocationEndpointsDoh,
            Map<String, dynamic>
          >(doh, (value) => value.toMap()),
      'dot':
          pulumi.Input.mapInputValue<
            GetZeroTrustDnsLocationEndpointsDot,
            Map<String, dynamic>
          >(dot, (value) => value.toMap()),
      'ipv4':
          pulumi.Input.mapInputValue<
            GetZeroTrustDnsLocationEndpointsIpv4,
            Map<String, dynamic>
          >(ipv4, (value) => value.toMap()),
      'ipv6':
          pulumi.Input.mapInputValue<
            GetZeroTrustDnsLocationEndpointsIpv6,
            Map<String, dynamic>
          >(ipv6, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doh: pulumi.decodeObjectInput(
        map['doh'],
        GetZeroTrustDnsLocationEndpointsDoh.fromMap,
      ),
      dot: pulumi.decodeObjectInput(
        map['dot'],
        GetZeroTrustDnsLocationEndpointsDot.fromMap,
      ),
      ipv4: pulumi.decodeObjectInput(
        map['ipv4'],
        GetZeroTrustDnsLocationEndpointsIpv4.fromMap,
      ),
      ipv6: pulumi.decodeObjectInput(
        map['ipv6'],
        GetZeroTrustDnsLocationEndpointsIpv6.fromMap,
      ),
    );
  }
}
