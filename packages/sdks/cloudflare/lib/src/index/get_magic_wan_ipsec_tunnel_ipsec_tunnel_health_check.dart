// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_wan_ipsec_tunnel_ipsec_tunnel_health_check_target.dart';

class const GetMagicWanIpsecTunnelIpsecTunnelHealthCheck({
  /// The direction of the flow of the healthcheck. Either unidirectional, where the probe comes to you via the tunnel and the result comes back to Cloudflare via the open Internet, or bidirectional where both the probe and result come and go via the tunnel.
  /// Available values: "unidirectional", "bidirectional".
  required final pulumi.Input<String> direction,

  /// Determines whether to run healthchecks for a tunnel.
  required final pulumi.Input<bool> enabled,

  /// How frequent the health check is run. The default value is `mid`.
  /// Available values: "low", "mid", "high".
  required final pulumi.Input<String> rate,

  /// The destination address in a request type health check. After the healthcheck is decapsulated at the customer end of the tunnel, the ICMP echo will be forwarded to this address. This field defaults to `customerGreEndpoint address`. This field is ignored for bidirectional healthchecks as the interface*address (not assigned to the Cloudflare side of the tunnel) is used as the target. Must be in object form if the x-magic-new-hc-target header is set to true and string form if x-magic-new-hc-target is absent or set to false.
  required final pulumi.Input<
    GetMagicWanIpsecTunnelIpsecTunnelHealthCheckTarget
  >
  target,

  /// The type of healthcheck to run, reply or request. The default value is `reply`.
  /// Available values: "reply", "request".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': direction,
      'enabled': enabled,
      'rate': rate,
      'target':
          pulumi.Input.mapInputValue<
            GetMagicWanIpsecTunnelIpsecTunnelHealthCheckTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      rate: pulumi.decodeInput(map['rate'], pulumi.decodeString),
      target: pulumi.decodeObjectInput(
        map['target'],
        GetMagicWanIpsecTunnelIpsecTunnelHealthCheckTarget.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
