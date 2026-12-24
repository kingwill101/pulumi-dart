// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_advertised_ip_range_compute_v1.dart';
import 'router_bgp_advertise_mode_compute_v1.dart';
import 'router_bgp_advertised_groups_item_compute_v1.dart';

class const RouterBgpComputeV1({
  /// User-specified flag to indicate which mode to use for advertisement. The options are DEFAULT or CUSTOM.
  final pulumi.Input<RouterBgpAdvertiseModeComputeV1?>? advertiseMode,

  /// User-specified list of prefix groups to advertise in custom mode. This field can only be populated if advertise_mode is CUSTOM and is advertised to all peers of the router. These groups will be advertised in addition to any specified prefixes. Leave this field blank to advertise no custom groups.
  final pulumi.Input<List<RouterBgpAdvertisedGroupsItemComputeV1>?>?
  advertisedGroups,

  /// User-specified list of individual IP ranges to advertise in custom mode. This field can only be populated if advertise_mode is CUSTOM and is advertised to all peers of the router. These IP ranges will be advertised in addition to any specified groups. Leave this field blank to advertise no custom IP ranges.
  final pulumi.Input<List<RouterAdvertisedIpRangeComputeV1>?>?
  advertisedIpRanges,

  /// Local BGP Autonomous System Number (ASN). Must be an RFC6996 private ASN, either 16-bit or 32-bit. The value will be fixed for this router resource. All VPN tunnels that link to this router will have the same local ASN.
  final pulumi.Input<int?>? asn,

  /// The interval in seconds between BGP keepalive messages that are sent to the peer. Hold time is three times the interval at which keepalive messages are sent, and the hold time is the maximum number of seconds allowed to elapse between successive keepalive messages that BGP receives from a peer. BGP will use the smaller of either the local hold time value or the peer's hold time value as the hold time for the BGP connection between the two peers. If set, this value must be between 20 and 60. The default is 20.
  final pulumi.Input<int?>? keepaliveInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertiseMode':
          ?pulumi.Input.mapOptionalInputValue<
            RouterBgpAdvertiseModeComputeV1,
            String
          >(advertiseMode, (value) => value.wireValue),
      'advertisedGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterBgpAdvertisedGroupsItemComputeV1>,
            List<String>
          >(
            advertisedGroups,
            (value) =>
                pulumi.Input.encodeList<
                  RouterBgpAdvertisedGroupsItemComputeV1,
                  String
                >(value, (value) => value.wireValue),
          ),
      'advertisedIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterAdvertisedIpRangeComputeV1>,
            List<Map<String, dynamic>>
          >(
            advertisedIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  RouterAdvertisedIpRangeComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'asn': ?asn,
      'keepaliveInterval': ?keepaliveInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advertiseMode: pulumi.decodeEnumOptionalInput(
        map['advertiseMode'],
        RouterBgpAdvertiseModeComputeV1.fromValue,
      ),
      advertisedGroups: pulumi.decodeOptionalInput(
        map['advertisedGroups'],
        (value) => pulumi.decodeEnumList(
          value,
          RouterBgpAdvertisedGroupsItemComputeV1.fromValue,
        ),
      ),
      advertisedIpRanges: pulumi.decodeOptionalInput(
        map['advertisedIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterAdvertisedIpRangeComputeV1.fromMap,
        ),
      ),
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeInt),
      keepaliveInterval: pulumi.decodeOptionalInput(
        map['keepaliveInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
