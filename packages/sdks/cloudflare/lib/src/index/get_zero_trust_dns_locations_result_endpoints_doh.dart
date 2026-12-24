// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dns_locations_result_endpoints_doh_network.dart';

class const GetZeroTrustDnsLocationsResultEndpointsDoh({
  /// Indicate whether the DOH endpoint is enabled for this location.
  required final pulumi.Input<bool> enabled,

  /// Specify the list of allowed source IP network ranges for this endpoint. When the list is empty, the endpoint allows all source IPs. The list takes effect only if the endpoint is enabled for this location.
  required final pulumi.Input<
    List<GetZeroTrustDnsLocationsResultEndpointsDohNetwork>
  >
  networks,

  /// Specify whether the DOH endpoint requires user identity authentication.
  required final pulumi.Input<bool> requireToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'networks':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDnsLocationsResultEndpointsDohNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDnsLocationsResultEndpointsDohNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requireToken': requireToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      networks: pulumi.decodeInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDnsLocationsResultEndpointsDohNetwork.fromMap,
        ),
      ),
      requireToken: pulumi.decodeInput(map['requireToken'], pulumi.decodeBool),
    );
  }
}
