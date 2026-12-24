// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_listener_connection_pool_grpc.dart';
import 'virtual_node_spec_listener_connection_pool_http.dart';
import 'virtual_node_spec_listener_connection_pool_http2.dart';
import 'virtual_node_spec_listener_connection_pool_tcp.dart';

class const VirtualNodeSpecListenerConnectionPool({
  /// Timeouts for gRPC listeners. See `spec.listener.timeout.grpc` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerConnectionPoolGrpc?>? grpc,

  /// Timeouts for HTTP2 listeners. See `spec.listener.timeout.http2` Block for details.
  final pulumi.Input<List<VirtualNodeSpecListenerConnectionPoolHttp2>?>? http2s,

  /// Timeouts for HTTP listeners. See `spec.listener.timeout.http` Block for details.
  final pulumi.Input<List<VirtualNodeSpecListenerConnectionPoolHttp>?>? https,

  /// Timeouts for TCP listeners. See `spec.listener.timeout.tcp` Block for details.
  final pulumi.Input<List<VirtualNodeSpecListenerConnectionPoolTcp>?>? tcps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpc':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerConnectionPoolGrpc,
            Map<String, dynamic>
          >(grpc, (value) => value.toMap()),
      'http2s':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNodeSpecListenerConnectionPoolHttp2>,
            List<Map<String, dynamic>>
          >(
            http2s,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNodeSpecListenerConnectionPoolHttp2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'https':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNodeSpecListenerConnectionPoolHttp>,
            List<Map<String, dynamic>>
          >(
            https,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNodeSpecListenerConnectionPoolHttp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tcps':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNodeSpecListenerConnectionPoolTcp>,
            List<Map<String, dynamic>>
          >(
            tcps,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNodeSpecListenerConnectionPoolTcp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpc: pulumi.decodeOptionalObjectInput(
        map['grpc'],
        VirtualNodeSpecListenerConnectionPoolGrpc.fromMap,
      ),
      http2s: pulumi.decodeOptionalInput(
        map['http2s'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNodeSpecListenerConnectionPoolHttp2.fromMap,
        ),
      ),
      https: pulumi.decodeOptionalInput(
        map['https'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNodeSpecListenerConnectionPoolHttp.fromMap,
        ),
      ),
      tcps: pulumi.decodeOptionalInput(
        map['tcps'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNodeSpecListenerConnectionPoolTcp.fromMap,
        ),
      ),
    );
  }
}
