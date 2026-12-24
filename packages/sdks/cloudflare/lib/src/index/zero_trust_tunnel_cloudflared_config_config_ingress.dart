// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_tunnel_cloudflared_config_config_ingress_origin_request.dart';

class const ZeroTrustTunnelCloudflaredConfigConfigIngress({
  /// Public hostname for this service.
  final pulumi.Input<String?>? hostname,

  /// Configuration parameters for the public hostname specific connection settings between cloudflared and origin server.
  final pulumi.Input<
    ZeroTrustTunnelCloudflaredConfigConfigIngressOriginRequest?
  >?
  originRequest,

  /// Requests with this path route to this public hostname.
  final pulumi.Input<String?>? path,

  /// Protocol and address of destination server. Supported protocols: http://, https://, unix://, tcp://, ssh://, rdp://, unix+tls://, smb://. Alternatively can return a HTTP status code http*status:[code] e.g. 'http*status:404'.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': ?hostname,
      'originRequest':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustTunnelCloudflaredConfigConfigIngressOriginRequest,
            Map<String, dynamic>
          >(originRequest, (value) => value.toMap()),
      'path': ?path,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      originRequest: pulumi.decodeOptionalObjectInput(
        map['originRequest'],
        ZeroTrustTunnelCloudflaredConfigConfigIngressOriginRequest.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
