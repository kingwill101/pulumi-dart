// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_wan_static_addressing.dart';

/// Result data returned by getMagicTransitSiteWan.
class const GetMagicTransitSiteWanResult({
  /// Identifier
  final String? accountId,

  /// Magic WAN health check rate for tunnels created on this link. The default value is `mid`.
  /// Available values: "low", "mid", "high".
  final String? healthCheckRate,

  /// Identifier
  final String? id,
  final bool? loadBalanceInnerFlows,
  final String? name,
  final int? physport,

  /// Priority of WAN for traffic loadbalancing.
  final int? priority,

  /// Provisioned download rate of the WAN circuit in kilobits per second.
  final int? provisionedDownloadKbps,

  /// Provisioned upload rate of the WAN circuit in kilobits per second.
  final int? provisionedUploadKbps,

  /// Identifier
  final String? siteId,

  /// (optional) if omitted, use DHCP. Submit secondary*address when site is in high availability mode.
  final GetMagicTransitSiteWanStaticAddressing? staticAddressing,

  /// VLAN ID. Use zero for untagged.
  final int? vlanTag,

  /// Identifier
  final String? wanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'healthCheckRate': ?healthCheckRate,
      'id': ?id,
      'loadBalanceInnerFlows': ?loadBalanceInnerFlows,
      'name': ?name,
      'physport': ?physport,
      'priority': ?priority,
      'provisionedDownloadKbps': ?provisionedDownloadKbps,
      'provisionedUploadKbps': ?provisionedUploadKbps,
      'siteId': ?siteId,
      'staticAddressing': ?staticAddressing?.toMap(),
      'vlanTag': ?vlanTag,
      'wanId': ?wanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      healthCheckRate: pulumi.decodeOptional(
        map['healthCheckRate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loadBalanceInnerFlows: pulumi.decodeOptional(
        map['loadBalanceInnerFlows'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      physport: pulumi.decodeOptional(map['physport'], pulumi.decodeInt),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      provisionedDownloadKbps: pulumi.decodeOptional(
        map['provisionedDownloadKbps'],
        pulumi.decodeInt,
      ),
      provisionedUploadKbps: pulumi.decodeOptional(
        map['provisionedUploadKbps'],
        pulumi.decodeInt,
      ),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
      staticAddressing: pulumi.decodeNullableObject(
        map['staticAddressing'],
        GetMagicTransitSiteWanStaticAddressing.fromMap,
      ),
      vlanTag: pulumi.decodeOptional(map['vlanTag'], pulumi.decodeInt),
      wanId: pulumi.decodeOptional(map['wanId'], pulumi.decodeString),
    );
  }
}
