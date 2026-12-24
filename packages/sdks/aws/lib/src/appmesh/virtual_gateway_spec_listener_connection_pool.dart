// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_listener_connection_pool_grpc.dart';
import 'virtual_gateway_spec_listener_connection_pool_http.dart';
import 'virtual_gateway_spec_listener_connection_pool_http2.dart';

class const VirtualGatewaySpecListenerConnectionPool({
  /// Connection pool information for gRPC listeners. See `grpc` Block for details.
  final pulumi.Input<VirtualGatewaySpecListenerConnectionPoolGrpc?>? grpc,

  /// Connection pool information for HTTP listeners. See `http` Block for details.
  final pulumi.Input<VirtualGatewaySpecListenerConnectionPoolHttp?>? http,

  /// Connection pool information for HTTP2 listeners. See `http2` Block for details.
  final pulumi.Input<VirtualGatewaySpecListenerConnectionPoolHttp2?>? http2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpc':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerConnectionPoolGrpc,
            Map<String, dynamic>
          >(grpc, (value) => value.toMap()),
      'http':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerConnectionPoolHttp,
            Map<String, dynamic>
          >(http, (value) => value.toMap()),
      'http2':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerConnectionPoolHttp2,
            Map<String, dynamic>
          >(http2, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpc: pulumi.decodeOptionalObjectInput(
        map['grpc'],
        VirtualGatewaySpecListenerConnectionPoolGrpc.fromMap,
      ),
      http: pulumi.decodeOptionalObjectInput(
        map['http'],
        VirtualGatewaySpecListenerConnectionPoolHttp.fromMap,
      ),
      http2: pulumi.decodeOptionalObjectInput(
        map['http2'],
        VirtualGatewaySpecListenerConnectionPoolHttp2.fromMap,
      ),
    );
  }
}
