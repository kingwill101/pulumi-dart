// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_warp_connector_config_config_vip.dart';
import 'get_zero_trust_tunnel_warp_connector_config_config_vips_previouse.dart';

class const GetZeroTrustTunnelWarpConnectorConfigConfig({
  /// Floating Network Resource ID — the secondary ENI that is moved between nodes on failover.
  required final pulumi.Input<String> fnrId,

  /// VIPs to assign on the CloudflareWARP interface.
  required final pulumi.Input<
    List<GetZeroTrustTunnelWarpConnectorConfigConfigVip>
  >
  vips,

  /// VIPs to clean up on demotion or version drift.
  required final pulumi.Input<
    List<GetZeroTrustTunnelWarpConnectorConfigConfigVipsPreviouse>
  >
  vipsPreviouses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fnrId': fnrId,
      'vips':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustTunnelWarpConnectorConfigConfigVip>,
            List<Map<String, dynamic>>
          >(
            vips,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustTunnelWarpConnectorConfigConfigVip,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vipsPreviouses':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustTunnelWarpConnectorConfigConfigVipsPreviouse>,
            List<Map<String, dynamic>>
          >(
            vipsPreviouses,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustTunnelWarpConnectorConfigConfigVipsPreviouse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fnrId: pulumi.decodeInput(map['fnrId'], pulumi.decodeString),
      vips: pulumi.decodeInput(
        map['vips'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustTunnelWarpConnectorConfigConfigVip.fromMap,
        ),
      ),
      vipsPreviouses: pulumi.decodeInput(
        map['vipsPreviouses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustTunnelWarpConnectorConfigConfigVipsPreviouse.fromMap,
        ),
      ),
    );
  }
}
