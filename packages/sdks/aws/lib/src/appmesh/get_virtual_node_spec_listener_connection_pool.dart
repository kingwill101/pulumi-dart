// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_listener_connection_pool_grpc.dart';
import 'get_virtual_node_spec_listener_connection_pool_http.dart';
import 'get_virtual_node_spec_listener_connection_pool_http2.dart';
import 'get_virtual_node_spec_listener_connection_pool_tcp.dart';

class const GetVirtualNodeSpecListenerConnectionPool({
  /// Timeouts for gRPC listeners. See `spec.listener.timeout.grpc` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecListenerConnectionPoolGrpc>
  >
  grpcs,

  /// Timeouts for HTTP2 listeners. See `spec.listener.timeout.http2` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecListenerConnectionPoolHttp2>
  >
  http2s,

  /// Timeouts for HTTP listeners. See `spec.listener.timeout.http` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecListenerConnectionPoolHttp>
  >
  https,

  /// Timeouts for TCP listeners. See `spec.listener.timeout.tcp` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerConnectionPoolTcp>>
  tcps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpcs':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerConnectionPoolGrpc>,
            List<Map<String, dynamic>>
          >(
            grpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerConnectionPoolGrpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'http2s':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerConnectionPoolHttp2>,
            List<Map<String, dynamic>>
          >(
            http2s,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerConnectionPoolHttp2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'https':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerConnectionPoolHttp>,
            List<Map<String, dynamic>>
          >(
            https,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerConnectionPoolHttp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tcps':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerConnectionPoolTcp>,
            List<Map<String, dynamic>>
          >(
            tcps,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerConnectionPoolTcp,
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
          GetVirtualNodeSpecListenerConnectionPoolGrpc.fromMap,
        ),
      ),
      http2s: pulumi.decodeInput(
        map['http2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerConnectionPoolHttp2.fromMap,
        ),
      ),
      https: pulumi.decodeInput(
        map['https'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerConnectionPoolHttp.fromMap,
        ),
      ),
      tcps: pulumi.decodeInput(
        map['tcps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerConnectionPoolTcp.fromMap,
        ),
      ),
    );
  }
}
