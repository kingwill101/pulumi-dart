// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_cloudflared_config_config_ingress_origin_request.dart';

class const GetZeroTrustTunnelCloudflaredConfigConfigIngress({
  /// Public hostname for this service.
  required final pulumi.Input<String> hostname,

  /// Configuration parameters for the public hostname specific connection settings between cloudflared and origin server.
  required final pulumi.Input<
    GetZeroTrustTunnelCloudflaredConfigConfigIngressOriginRequest
  >
  originRequest,

  /// Requests with this path route to this public hostname.
  required final pulumi.Input<String> path,

  /// Protocol and address of destination server. Supported protocols: http://, https://, unix://, tcp://, ssh://, rdp://, unix+tls://, smb://. Alternatively can return a HTTP status code http*status:[code] e.g. 'http*status:404'.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': hostname,
      'originRequest':
          pulumi.Input.mapInputValue<
            GetZeroTrustTunnelCloudflaredConfigConfigIngressOriginRequest,
            Map<String, dynamic>
          >(originRequest, (value) => value.toMap()),
      'path': path,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      originRequest: pulumi.decodeObjectInput(
        map['originRequest'],
        GetZeroTrustTunnelCloudflaredConfigConfigIngressOriginRequest.fromMap,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
