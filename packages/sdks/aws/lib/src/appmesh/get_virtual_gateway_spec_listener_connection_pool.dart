// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_listener_connection_pool_grpc.dart';
import 'get_virtual_gateway_spec_listener_connection_pool_http.dart';
import 'get_virtual_gateway_spec_listener_connection_pool_http2.dart';

class const GetVirtualGatewaySpecListenerConnectionPool({
  required final pulumi.Input<
    List<GetVirtualGatewaySpecListenerConnectionPoolGrpc>
  >
  grpcs,
  required final pulumi.Input<
    List<GetVirtualGatewaySpecListenerConnectionPoolHttp2>
  >
  http2s,
  required final pulumi.Input<
    List<GetVirtualGatewaySpecListenerConnectionPoolHttp>
  >
  https,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpcs':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerConnectionPoolGrpc>,
            List<Map<String, dynamic>>
          >(
            grpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerConnectionPoolGrpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'http2s':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerConnectionPoolHttp2>,
            List<Map<String, dynamic>>
          >(
            http2s,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerConnectionPoolHttp2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'https':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerConnectionPoolHttp>,
            List<Map<String, dynamic>>
          >(
            https,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerConnectionPoolHttp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpcs: pulumi.decodeInput(
        map['grpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerConnectionPoolGrpc.fromMap,
        ),
      ),
      http2s: pulumi.decodeInput(
        map['http2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerConnectionPoolHttp2.fromMap,
        ),
      ),
      https: pulumi.decodeInput(
        map['https'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerConnectionPoolHttp.fromMap,
        ),
      ),
    );
  }
}
