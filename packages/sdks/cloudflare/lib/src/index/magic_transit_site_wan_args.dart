// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_transit_site_wan_static_addressing.dart';

/// {@template pulumi_index_magic_transit_site_wan_magic_transit_site_wan_args_doc}
/// The set of arguments for MagicTransitSiteWan.
/// {@endtemplate}
/// {@macro pulumi_index_magic_transit_site_wan_magic_transit_site_wan_args_doc}
class const MagicTransitSiteWanArgs({
  /// Identifier
  required final pulumi.Input<String> accountId,

  /// Magic WAN health check rate for tunnels created on this link. The default value is `mid`.
  /// Available values: "low", "mid", "high".
  final pulumi.Input<String?>? healthCheckRate,
  final pulumi.Input<bool?>? loadBalanceInnerFlows,
  final pulumi.Input<String?>? name,
  required final pulumi.Input<int> physport,
  final pulumi.Input<int?>? priority,

  /// Provisioned download rate of the WAN circuit in kilobits per second.
  final pulumi.Input<int?>? provisionedDownloadKbps,

  /// Provisioned upload rate of the WAN circuit in kilobits per second.
  final pulumi.Input<int?>? provisionedUploadKbps,

  /// Identifier
  required final pulumi.Input<String> siteId,

  /// Static addressing configuration for a WAN. Omit to use DHCP. Submit secondary*address when the site is in high availability mode.
  final pulumi.Input<MagicTransitSiteWanStaticAddressing?>? staticAddressing,

  /// VLAN ID. Use zero for untagged.
  final pulumi.Input<int?>? vlanTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'healthCheckRate': ?healthCheckRate,
      'loadBalanceInnerFlows': ?loadBalanceInnerFlows,
      'name': ?name,
      'physport': physport,
      'priority': ?priority,
      'provisionedDownloadKbps': ?provisionedDownloadKbps,
      'provisionedUploadKbps': ?provisionedUploadKbps,
      'siteId': siteId,
      'staticAddressing':
          ?pulumi.Input.mapOptionalInputValue<
            MagicTransitSiteWanStaticAddressing,
            Map<String, dynamic>
          >(staticAddressing, (value) => value.toMap()),
      'vlanTag': ?vlanTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      healthCheckRate: pulumi.decodeOptionalInput(
        map['healthCheckRate'],
        pulumi.decodeString,
      ),
      loadBalanceInnerFlows: pulumi.decodeOptionalInput(
        map['loadBalanceInnerFlows'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      physport: pulumi.decodeInput(map['physport'], pulumi.decodeInt),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      provisionedDownloadKbps: pulumi.decodeOptionalInput(
        map['provisionedDownloadKbps'],
        pulumi.decodeInt,
      ),
      provisionedUploadKbps: pulumi.decodeOptionalInput(
        map['provisionedUploadKbps'],
        pulumi.decodeInt,
      ),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
      staticAddressing: pulumi.decodeOptionalObjectInput(
        map['staticAddressing'],
        MagicTransitSiteWanStaticAddressing.fromMap,
      ),
      vlanTag: pulumi.decodeOptionalInput(map['vlanTag'], pulumi.decodeInt),
    );
  }
}
