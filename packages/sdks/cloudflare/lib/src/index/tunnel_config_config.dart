// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tunnel_config_config_ingress.dart';
import 'tunnel_config_config_origin_request.dart';

class const TunnelConfigConfig({
  /// List of public hostname definitions. At least one ingress rule needs to be defined for the tunnel.
  final pulumi.Input<List<TunnelConfigConfigIngress>?>? ingresses,

  /// Configuration parameters for the public hostname specific connection settings between cloudflared and origin server.
  final pulumi.Input<TunnelConfigConfigOriginRequest?>? originRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<TunnelConfigConfigIngress>,
            List<Map<String, dynamic>>
          >(
            ingresses,
            (value) =>
                pulumi.Input.encodeList<
                  TunnelConfigConfigIngress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'originRequest':
          ?pulumi.Input.mapOptionalInputValue<
            TunnelConfigConfigOriginRequest,
            Map<String, dynamic>
          >(originRequest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingresses: pulumi.decodeOptionalInput(
        map['ingresses'],
        (value) =>
            pulumi.decodeObjectList(value, TunnelConfigConfigIngress.fromMap),
      ),
      originRequest: pulumi.decodeOptionalObjectInput(
        map['originRequest'],
        TunnelConfigConfigOriginRequest.fromMap,
      ),
    );
  }
}
