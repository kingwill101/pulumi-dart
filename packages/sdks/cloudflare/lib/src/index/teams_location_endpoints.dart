// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'teams_location_endpoints_doh.dart';
import 'teams_location_endpoints_dot.dart';
import 'teams_location_endpoints_ipv4.dart';
import 'teams_location_endpoints_ipv6.dart';

class const TeamsLocationEndpoints({
  required final pulumi.Input<TeamsLocationEndpointsDoh> doh,
  required final pulumi.Input<TeamsLocationEndpointsDot> dot,
  required final pulumi.Input<TeamsLocationEndpointsIpv4> ipv4,
  required final pulumi.Input<TeamsLocationEndpointsIpv6> ipv6,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doh':
          pulumi.Input.mapInputValue<
            TeamsLocationEndpointsDoh,
            Map<String, dynamic>
          >(doh, (value) => value.toMap()),
      'dot':
          pulumi.Input.mapInputValue<
            TeamsLocationEndpointsDot,
            Map<String, dynamic>
          >(dot, (value) => value.toMap()),
      'ipv4':
          pulumi.Input.mapInputValue<
            TeamsLocationEndpointsIpv4,
            Map<String, dynamic>
          >(ipv4, (value) => value.toMap()),
      'ipv6':
          pulumi.Input.mapInputValue<
            TeamsLocationEndpointsIpv6,
            Map<String, dynamic>
          >(ipv6, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doh: pulumi.decodeObjectInput(
        map['doh'],
        TeamsLocationEndpointsDoh.fromMap,
      ),
      dot: pulumi.decodeObjectInput(
        map['dot'],
        TeamsLocationEndpointsDot.fromMap,
      ),
      ipv4: pulumi.decodeObjectInput(
        map['ipv4'],
        TeamsLocationEndpointsIpv4.fromMap,
      ),
      ipv6: pulumi.decodeObjectInput(
        map['ipv6'],
        TeamsLocationEndpointsIpv6.fromMap,
      ),
    );
  }
}
