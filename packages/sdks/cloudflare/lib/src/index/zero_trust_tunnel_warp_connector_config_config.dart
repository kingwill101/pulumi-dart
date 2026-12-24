// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_tunnel_warp_connector_config_config_vip.dart';
import 'zero_trust_tunnel_warp_connector_config_config_vips_previouse.dart';

class const ZeroTrustTunnelWarpConnectorConfigConfig({
  /// Floating Network Resource ID — the secondary ENI that is moved between nodes on failover.
  final pulumi.Input<String?>? fnrId,

  /// VIPs to assign on the CloudflareWARP interface.
  final pulumi.Input<List<ZeroTrustTunnelWarpConnectorConfigConfigVip>?>? vips,

  /// VIPs to clean up on demotion or version drift.
  final pulumi.Input<
    List<ZeroTrustTunnelWarpConnectorConfigConfigVipsPreviouse>?
  >?
  vipsPreviouses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fnrId': ?fnrId,
      'vips':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustTunnelWarpConnectorConfigConfigVip>,
            List<Map<String, dynamic>>
          >(
            vips,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustTunnelWarpConnectorConfigConfigVip,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vipsPreviouses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustTunnelWarpConnectorConfigConfigVipsPreviouse>,
            List<Map<String, dynamic>>
          >(
            vipsPreviouses,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustTunnelWarpConnectorConfigConfigVipsPreviouse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fnrId: pulumi.decodeOptionalInput(map['fnrId'], pulumi.decodeString),
      vips: pulumi.decodeOptionalInput(
        map['vips'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustTunnelWarpConnectorConfigConfigVip.fromMap,
        ),
      ),
      vipsPreviouses: pulumi.decodeOptionalInput(
        map['vipsPreviouses'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustTunnelWarpConnectorConfigConfigVipsPreviouse.fromMap,
        ),
      ),
    );
  }
}
