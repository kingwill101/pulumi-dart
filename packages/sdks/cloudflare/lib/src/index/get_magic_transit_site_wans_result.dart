// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_wans_result_static_addressing.dart';

class const GetMagicTransitSiteWansResult({
  /// Magic WAN health check rate for tunnels created on this link. The default value is `mid`.
  /// Available values: "low", "mid", "high".
  required final pulumi.Input<String> healthCheckRate,

  /// Identifier
  required final pulumi.Input<String> id,
  required final pulumi.Input<bool> loadBalanceInnerFlows,
  required final pulumi.Input<String> name,
  required final pulumi.Input<int> physport,

  /// Priority of WAN for traffic loadbalancing.
  required final pulumi.Input<int> priority,

  /// Provisioned download rate of the WAN circuit in kilobits per second.
  required final pulumi.Input<int> provisionedDownloadKbps,

  /// Provisioned upload rate of the WAN circuit in kilobits per second.
  required final pulumi.Input<int> provisionedUploadKbps,

  /// Identifier
  required final pulumi.Input<String> siteId,

  /// (optional) if omitted, use DHCP. Submit secondary*address when site is in high availability mode.
  required final pulumi.Input<GetMagicTransitSiteWansResultStaticAddressing>
  staticAddressing,

  /// VLAN ID. Use zero for untagged.
  required final pulumi.Input<int> vlanTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheckRate': healthCheckRate,
      'id': id,
      'loadBalanceInnerFlows': loadBalanceInnerFlows,
      'name': name,
      'physport': physport,
      'priority': priority,
      'provisionedDownloadKbps': provisionedDownloadKbps,
      'provisionedUploadKbps': provisionedUploadKbps,
      'siteId': siteId,
      'staticAddressing':
          pulumi.Input.mapInputValue<
            GetMagicTransitSiteWansResultStaticAddressing,
            Map<String, dynamic>
          >(staticAddressing, (value) => value.toMap()),
      'vlanTag': vlanTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheckRate: pulumi.decodeInput(
        map['healthCheckRate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      loadBalanceInnerFlows: pulumi.decodeInput(
        map['loadBalanceInnerFlows'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      physport: pulumi.decodeInput(map['physport'], pulumi.decodeInt),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      provisionedDownloadKbps: pulumi.decodeInput(
        map['provisionedDownloadKbps'],
        pulumi.decodeInt,
      ),
      provisionedUploadKbps: pulumi.decodeInput(
        map['provisionedUploadKbps'],
        pulumi.decodeInt,
      ),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
      staticAddressing: pulumi.decodeObjectInput(
        map['staticAddressing'],
        GetMagicTransitSiteWansResultStaticAddressing.fromMap,
      ),
      vlanTag: pulumi.decodeInput(map['vlanTag'], pulumi.decodeInt),
    );
  }
}
