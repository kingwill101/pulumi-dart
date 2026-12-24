// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dns_locations_result_endpoints_doh.dart';
import 'get_zero_trust_dns_locations_result_endpoints_dot.dart';
import 'get_zero_trust_dns_locations_result_endpoints_ipv4.dart';
import 'get_zero_trust_dns_locations_result_endpoints_ipv6.dart';

class const GetZeroTrustDnsLocationsResultEndpoints({
  required final pulumi.Input<GetZeroTrustDnsLocationsResultEndpointsDoh> doh,
  required final pulumi.Input<GetZeroTrustDnsLocationsResultEndpointsDot> dot,
  required final pulumi.Input<GetZeroTrustDnsLocationsResultEndpointsIpv4> ipv4,
  required final pulumi.Input<GetZeroTrustDnsLocationsResultEndpointsIpv6> ipv6,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doh':
          pulumi.Input.mapInputValue<
            GetZeroTrustDnsLocationsResultEndpointsDoh,
            Map<String, dynamic>
          >(doh, (value) => value.toMap()),
      'dot':
          pulumi.Input.mapInputValue<
            GetZeroTrustDnsLocationsResultEndpointsDot,
            Map<String, dynamic>
          >(dot, (value) => value.toMap()),
      'ipv4':
          pulumi.Input.mapInputValue<
            GetZeroTrustDnsLocationsResultEndpointsIpv4,
            Map<String, dynamic>
          >(ipv4, (value) => value.toMap()),
      'ipv6':
          pulumi.Input.mapInputValue<
            GetZeroTrustDnsLocationsResultEndpointsIpv6,
            Map<String, dynamic>
          >(ipv6, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doh: pulumi.decodeObjectInput(
        map['doh'],
        GetZeroTrustDnsLocationsResultEndpointsDoh.fromMap,
      ),
      dot: pulumi.decodeObjectInput(
        map['dot'],
        GetZeroTrustDnsLocationsResultEndpointsDot.fromMap,
      ),
      ipv4: pulumi.decodeObjectInput(
        map['ipv4'],
        GetZeroTrustDnsLocationsResultEndpointsIpv4.fromMap,
      ),
      ipv6: pulumi.decodeObjectInput(
        map['ipv6'],
        GetZeroTrustDnsLocationsResultEndpointsIpv6.fromMap,
      ),
    );
  }
}
