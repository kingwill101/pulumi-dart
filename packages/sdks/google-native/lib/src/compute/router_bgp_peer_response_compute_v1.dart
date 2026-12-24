// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_advertised_ip_range_response_compute_v1.dart';
import 'router_bgp_peer_bfd_response_compute_v1.dart';
import 'router_bgp_peer_custom_learned_ip_range_response_compute_v1.dart';

class const RouterBgpPeerResponseComputeV1({
  /// User-specified flag to indicate which mode to use for advertisement.
  required final pulumi.Input<String> advertiseMode,

  /// User-specified list of prefix groups to advertise in custom mode, which currently supports the following option: - ALL_SUBNETS: Advertises all of the router's own VPC subnets. This excludes any routes learned for subnets that use VPC Network Peering. Note that this field can only be populated if advertise_mode is CUSTOM and overrides the list defined for the router (in the "bgp" message). These groups are advertised in addition to any specified prefixes. Leave this field blank to advertise no custom groups.
  required final pulumi.Input<List<String>> advertisedGroups,

  /// User-specified list of individual IP ranges to advertise in custom mode. This field can only be populated if advertise_mode is CUSTOM and overrides the list defined for the router (in the "bgp" message). These IP ranges are advertised in addition to any specified groups. Leave this field blank to advertise no custom IP ranges.
  required final pulumi.Input<List<RouterAdvertisedIpRangeResponseComputeV1>>
  advertisedIpRanges,

  /// The priority of routes advertised to this BGP peer. Where there is more than one matching route of maximum length, the routes with the lowest priority value win.
  required final pulumi.Input<int> advertisedRoutePriority,

  /// BFD configuration for the BGP peering.
  required final pulumi.Input<RouterBgpPeerBfdResponseComputeV1> bfd,

  /// A list of user-defined custom learned route IP address ranges for a BGP session.
  required final pulumi.Input<
    List<RouterBgpPeerCustomLearnedIpRangeResponseComputeV1>
  >
  customLearnedIpRanges,

  /// The user-defined custom learned route priority for a BGP session. This value is applied to all custom learned route ranges for the session. You can choose a value from `0` to `65335`. If you don't provide a value, Google Cloud assigns a priority of `100` to the ranges.
  required final pulumi.Input<int> customLearnedRoutePriority,

  /// The status of the BGP peer connection. If set to FALSE, any active session with the peer is terminated and all associated routing information is removed. If set to TRUE, the peer connection can be established with routing information. The default is TRUE.
  required final pulumi.Input<String> enable,

  /// Enable IPv6 traffic over BGP Peer. If not specified, it is disabled by default.
  required final pulumi.Input<bool> enableIpv6,

  /// Name of the interface the BGP peer is associated with.
  required final pulumi.Input<String> interfaceName,

  /// IP address of the interface inside Google Cloud Platform. Only IPv4 is supported.
  required final pulumi.Input<String> ipAddress,

  /// IPv6 address of the interface inside Google Cloud Platform.
  required final pulumi.Input<String> ipv6NexthopAddress,

  /// The resource that configures and manages this BGP peer. - MANAGED_BY_USER is the default value and can be managed by you or other users - MANAGED_BY_ATTACHMENT is a BGP peer that is configured and managed by Cloud Interconnect, specifically by an InterconnectAttachment of type PARTNER. Google automatically creates, updates, and deletes this type of BGP peer when the PARTNER InterconnectAttachment is created, updated, or deleted.
  required final pulumi.Input<String> managementType,

  /// Present if MD5 authentication is enabled for the peering. Must be the name of one of the entries in the Router.md5_authentication_keys. The field must comply with RFC1035.
  required final pulumi.Input<String> md5AuthenticationKeyName,

  /// Name of this BGP peer. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  required final pulumi.Input<String> name,

  /// Peer BGP Autonomous System Number (ASN). Each BGP interface may use a different value.
  required final pulumi.Input<int> peerAsn,

  /// IP address of the BGP interface outside Google Cloud Platform. Only IPv4 is supported.
  required final pulumi.Input<String> peerIpAddress,

  /// IPv6 address of the BGP interface outside Google Cloud Platform.
  required final pulumi.Input<String> peerIpv6NexthopAddress,

  /// URI of the VM instance that is used as third-party router appliances such as Next Gen Firewalls, Virtual Routers, or Router Appliances. The VM instance must be located in zones contained in the same region as this Cloud Router. The VM instance is the peer side of the BGP session.
  required final pulumi.Input<String> routerApplianceInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertiseMode': advertiseMode,
      'advertisedGroups': advertisedGroups,
      'advertisedIpRanges':
          pulumi.Input.mapInputValue<
            List<RouterAdvertisedIpRangeResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            advertisedIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  RouterAdvertisedIpRangeResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'advertisedRoutePriority': advertisedRoutePriority,
      'bfd':
          pulumi.Input.mapInputValue<
            RouterBgpPeerBfdResponseComputeV1,
            Map<String, dynamic>
          >(bfd, (value) => value.toMap()),
      'customLearnedIpRanges':
          pulumi.Input.mapInputValue<
            List<RouterBgpPeerCustomLearnedIpRangeResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            customLearnedIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  RouterBgpPeerCustomLearnedIpRangeResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customLearnedRoutePriority': customLearnedRoutePriority,
      'enable': enable,
      'enableIpv6': enableIpv6,
      'interfaceName': interfaceName,
      'ipAddress': ipAddress,
      'ipv6NexthopAddress': ipv6NexthopAddress,
      'managementType': managementType,
      'md5AuthenticationKeyName': md5AuthenticationKeyName,
      'name': name,
      'peerAsn': peerAsn,
      'peerIpAddress': peerIpAddress,
      'peerIpv6NexthopAddress': peerIpv6NexthopAddress,
      'routerApplianceInstance': routerApplianceInstance,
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
          RouterAdvertisedIpRangeResponseComputeV1.fromMap,
        ),
      ),
      advertisedRoutePriority: pulumi.decodeInput(
        map['advertisedRoutePriority'],
        pulumi.decodeInt,
      ),
      bfd: pulumi.decodeObjectInput(
        map['bfd'],
        RouterBgpPeerBfdResponseComputeV1.fromMap,
      ),
      customLearnedIpRanges: pulumi.decodeInput(
        map['customLearnedIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterBgpPeerCustomLearnedIpRangeResponseComputeV1.fromMap,
        ),
      ),
      customLearnedRoutePriority: pulumi.decodeInput(
        map['customLearnedRoutePriority'],
        pulumi.decodeInt,
      ),
      enable: pulumi.decodeInput(map['enable'], pulumi.decodeString),
      enableIpv6: pulumi.decodeInput(map['enableIpv6'], pulumi.decodeBool),
      interfaceName: pulumi.decodeInput(
        map['interfaceName'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      ipv6NexthopAddress: pulumi.decodeInput(
        map['ipv6NexthopAddress'],
        pulumi.decodeString,
      ),
      managementType: pulumi.decodeInput(
        map['managementType'],
        pulumi.decodeString,
      ),
      md5AuthenticationKeyName: pulumi.decodeInput(
        map['md5AuthenticationKeyName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      peerAsn: pulumi.decodeInput(map['peerAsn'], pulumi.decodeInt),
      peerIpAddress: pulumi.decodeInput(
        map['peerIpAddress'],
        pulumi.decodeString,
      ),
      peerIpv6NexthopAddress: pulumi.decodeInput(
        map['peerIpv6NexthopAddress'],
        pulumi.decodeString,
      ),
      routerApplianceInstance: pulumi.decodeInput(
        map['routerApplianceInstance'],
        pulumi.decodeString,
      ),
    );
  }
}
