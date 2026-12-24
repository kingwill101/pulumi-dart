// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_advertised_ip_range_compute_v1.dart';
import 'router_bgp_peer_advertise_mode_compute_v1.dart';
import 'router_bgp_peer_advertised_groups_item_compute_v1.dart';
import 'router_bgp_peer_bfd_compute_v1.dart';
import 'router_bgp_peer_custom_learned_ip_range_compute_v1.dart';
import 'router_bgp_peer_enable_compute_v1.dart';

class const RouterBgpPeerComputeV1({
  /// User-specified flag to indicate which mode to use for advertisement.
  final pulumi.Input<RouterBgpPeerAdvertiseModeComputeV1?>? advertiseMode,

  /// User-specified list of prefix groups to advertise in custom mode, which currently supports the following option: - ALL_SUBNETS: Advertises all of the router's own VPC subnets. This excludes any routes learned for subnets that use VPC Network Peering. Note that this field can only be populated if advertise_mode is CUSTOM and overrides the list defined for the router (in the "bgp" message). These groups are advertised in addition to any specified prefixes. Leave this field blank to advertise no custom groups.
  final pulumi.Input<List<RouterBgpPeerAdvertisedGroupsItemComputeV1>?>?
  advertisedGroups,

  /// User-specified list of individual IP ranges to advertise in custom mode. This field can only be populated if advertise_mode is CUSTOM and overrides the list defined for the router (in the "bgp" message). These IP ranges are advertised in addition to any specified groups. Leave this field blank to advertise no custom IP ranges.
  final pulumi.Input<List<RouterAdvertisedIpRangeComputeV1>?>?
  advertisedIpRanges,

  /// The priority of routes advertised to this BGP peer. Where there is more than one matching route of maximum length, the routes with the lowest priority value win.
  final pulumi.Input<int?>? advertisedRoutePriority,

  /// BFD configuration for the BGP peering.
  final pulumi.Input<RouterBgpPeerBfdComputeV1?>? bfd,

  /// A list of user-defined custom learned route IP address ranges for a BGP session.
  final pulumi.Input<List<RouterBgpPeerCustomLearnedIpRangeComputeV1>?>?
  customLearnedIpRanges,

  /// The user-defined custom learned route priority for a BGP session. This value is applied to all custom learned route ranges for the session. You can choose a value from `0` to `65335`. If you don't provide a value, Google Cloud assigns a priority of `100` to the ranges.
  final pulumi.Input<int?>? customLearnedRoutePriority,

  /// The status of the BGP peer connection. If set to FALSE, any active session with the peer is terminated and all associated routing information is removed. If set to TRUE, the peer connection can be established with routing information. The default is TRUE.
  final pulumi.Input<RouterBgpPeerEnableComputeV1?>? enable,

  /// Enable IPv6 traffic over BGP Peer. If not specified, it is disabled by default.
  final pulumi.Input<bool?>? enableIpv6,

  /// Name of the interface the BGP peer is associated with.
  final pulumi.Input<String?>? interfaceName,

  /// IP address of the interface inside Google Cloud Platform. Only IPv4 is supported.
  final pulumi.Input<String?>? ipAddress,

  /// IPv6 address of the interface inside Google Cloud Platform.
  final pulumi.Input<String?>? ipv6NexthopAddress,

  /// Present if MD5 authentication is enabled for the peering. Must be the name of one of the entries in the Router.md5_authentication_keys. The field must comply with RFC1035.
  final pulumi.Input<String?>? md5AuthenticationKeyName,

  /// Name of this BGP peer. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// Peer BGP Autonomous System Number (ASN). Each BGP interface may use a different value.
  final pulumi.Input<int?>? peerAsn,

  /// IP address of the BGP interface outside Google Cloud Platform. Only IPv4 is supported.
  final pulumi.Input<String?>? peerIpAddress,

  /// IPv6 address of the BGP interface outside Google Cloud Platform.
  final pulumi.Input<String?>? peerIpv6NexthopAddress,

  /// URI of the VM instance that is used as third-party router appliances such as Next Gen Firewalls, Virtual Routers, or Router Appliances. The VM instance must be located in zones contained in the same region as this Cloud Router. The VM instance is the peer side of the BGP session.
  final pulumi.Input<String?>? routerApplianceInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertiseMode':
          ?pulumi.Input.mapOptionalInputValue<
            RouterBgpPeerAdvertiseModeComputeV1,
            String
          >(advertiseMode, (value) => value.wireValue),
      'advertisedGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterBgpPeerAdvertisedGroupsItemComputeV1>,
            List<String>
          >(
            advertisedGroups,
            (value) =>
                pulumi.Input.encodeList<
                  RouterBgpPeerAdvertisedGroupsItemComputeV1,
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
      'advertisedRoutePriority': ?advertisedRoutePriority,
      'bfd':
          ?pulumi.Input.mapOptionalInputValue<
            RouterBgpPeerBfdComputeV1,
            Map<String, dynamic>
          >(bfd, (value) => value.toMap()),
      'customLearnedIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterBgpPeerCustomLearnedIpRangeComputeV1>,
            List<Map<String, dynamic>>
          >(
            customLearnedIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  RouterBgpPeerCustomLearnedIpRangeComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customLearnedRoutePriority': ?customLearnedRoutePriority,
      'enable':
          ?pulumi.Input.mapOptionalInputValue<
            RouterBgpPeerEnableComputeV1,
            String
          >(enable, (value) => value.wireValue),
      'enableIpv6': ?enableIpv6,
      'interfaceName': ?interfaceName,
      'ipAddress': ?ipAddress,
      'ipv6NexthopAddress': ?ipv6NexthopAddress,
      'md5AuthenticationKeyName': ?md5AuthenticationKeyName,
      'name': ?name,
      'peerAsn': ?peerAsn,
      'peerIpAddress': ?peerIpAddress,
      'peerIpv6NexthopAddress': ?peerIpv6NexthopAddress,
      'routerApplianceInstance': ?routerApplianceInstance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advertiseMode: pulumi.decodeEnumOptionalInput(
        map['advertiseMode'],
        RouterBgpPeerAdvertiseModeComputeV1.fromValue,
      ),
      advertisedGroups: pulumi.decodeOptionalInput(
        map['advertisedGroups'],
        (value) => pulumi.decodeEnumList(
          value,
          RouterBgpPeerAdvertisedGroupsItemComputeV1.fromValue,
        ),
      ),
      advertisedIpRanges: pulumi.decodeOptionalInput(
        map['advertisedIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterAdvertisedIpRangeComputeV1.fromMap,
        ),
      ),
      advertisedRoutePriority: pulumi.decodeOptionalInput(
        map['advertisedRoutePriority'],
        pulumi.decodeInt,
      ),
      bfd: pulumi.decodeOptionalObjectInput(
        map['bfd'],
        RouterBgpPeerBfdComputeV1.fromMap,
      ),
      customLearnedIpRanges: pulumi.decodeOptionalInput(
        map['customLearnedIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterBgpPeerCustomLearnedIpRangeComputeV1.fromMap,
        ),
      ),
      customLearnedRoutePriority: pulumi.decodeOptionalInput(
        map['customLearnedRoutePriority'],
        pulumi.decodeInt,
      ),
      enable: pulumi.decodeEnumOptionalInput(
        map['enable'],
        RouterBgpPeerEnableComputeV1.fromValue,
      ),
      enableIpv6: pulumi.decodeOptionalInput(
        map['enableIpv6'],
        pulumi.decodeBool,
      ),
      interfaceName: pulumi.decodeOptionalInput(
        map['interfaceName'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipv6NexthopAddress: pulumi.decodeOptionalInput(
        map['ipv6NexthopAddress'],
        pulumi.decodeString,
      ),
      md5AuthenticationKeyName: pulumi.decodeOptionalInput(
        map['md5AuthenticationKeyName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerAsn: pulumi.decodeOptionalInput(map['peerAsn'], pulumi.decodeInt),
      peerIpAddress: pulumi.decodeOptionalInput(
        map['peerIpAddress'],
        pulumi.decodeString,
      ),
      peerIpv6NexthopAddress: pulumi.decodeOptionalInput(
        map['peerIpv6NexthopAddress'],
        pulumi.decodeString,
      ),
      routerApplianceInstance: pulumi.decodeOptionalInput(
        map['routerApplianceInstance'],
        pulumi.decodeString,
      ),
    );
  }
}
