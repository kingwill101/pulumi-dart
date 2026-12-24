// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_cloudflared_config_config_ingress.dart';
import 'get_zero_trust_tunnel_cloudflared_config_config_origin_request.dart';

class const GetZeroTrustTunnelCloudflaredConfigConfig({
  /// List of public hostname definitions. At least one ingress rule needs to be defined for the tunnel.
  required final pulumi.Input<
    List<GetZeroTrustTunnelCloudflaredConfigConfigIngress>
  >
  ingresses,

  /// Configuration parameters for the public hostname specific connection settings between cloudflared and origin server.
  required final pulumi.Input<
    GetZeroTrustTunnelCloudflaredConfigConfigOriginRequest
  >
  originRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingresses':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustTunnelCloudflaredConfigConfigIngress>,
            List<Map<String, dynamic>>
          >(
            ingresses,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustTunnelCloudflaredConfigConfigIngress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'originRequest':
          pulumi.Input.mapInputValue<
            GetZeroTrustTunnelCloudflaredConfigConfigOriginRequest,
            Map<String, dynamic>
          >(originRequest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingresses: pulumi.decodeInput(
        map['ingresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustTunnelCloudflaredConfigConfigIngress.fromMap,
        ),
      ),
      originRequest: pulumi.decodeObjectInput(
        map['originRequest'],
        GetZeroTrustTunnelCloudflaredConfigConfigOriginRequest.fromMap,
      ),
    );
  }
}
