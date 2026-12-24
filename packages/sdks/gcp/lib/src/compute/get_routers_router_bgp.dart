// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_routers_router_bgp_advertised_ip_range.dart';

class const GetRoutersRouterBgp({
  required final pulumi.Input<String> advertiseMode,
  required final pulumi.Input<List<String>> advertisedGroups,
  required final pulumi.Input<List<GetRoutersRouterBgpAdvertisedIpRange>>
  advertisedIpRanges,
  required final pulumi.Input<int> asn,
  required final pulumi.Input<int> keepaliveInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertiseMode': advertiseMode,
      'advertisedGroups': advertisedGroups,
      'advertisedIpRanges':
          pulumi.Input.mapInputValue<
            List<GetRoutersRouterBgpAdvertisedIpRange>,
            List<Map<String, dynamic>>
          >(
            advertisedIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoutersRouterBgpAdvertisedIpRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'asn': asn,
      'keepaliveInterval': keepaliveInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advertiseMode: pulumi.decodeInput(
        map['advertiseMode'],
        pulumi.decodeString,
      ),
      advertisedGroups: pulumi.decodeInput(
        map['advertisedGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      advertisedIpRanges: pulumi.decodeInput(
        map['advertisedIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoutersRouterBgpAdvertisedIpRange.fromMap,
        ),
      ),
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeInt),
      keepaliveInterval: pulumi.decodeInput(
        map['keepaliveInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
