// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'teams_location_endpoints_ipv6_network.dart';

class const TeamsLocationEndpointsIpv6({
  /// Indicate whether the IPV6 endpoint is enabled for this location.
  final pulumi.Input<bool?>? enabled,

  /// Specify the list of allowed source IPv6 network ranges for this endpoint. When the list is empty, the endpoint allows all source IPs. The list takes effect only if the endpoint is enabled for this location.
  final pulumi.Input<List<TeamsLocationEndpointsIpv6Network>?>? networks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<TeamsLocationEndpointsIpv6Network>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  TeamsLocationEndpointsIpv6Network,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          TeamsLocationEndpointsIpv6Network.fromMap,
        ),
      ),
    );
  }
}
