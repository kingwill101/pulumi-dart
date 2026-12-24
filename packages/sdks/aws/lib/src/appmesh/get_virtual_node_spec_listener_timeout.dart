// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_listener_timeout_grpc.dart';
import 'get_virtual_node_spec_listener_timeout_http.dart';
import 'get_virtual_node_spec_listener_timeout_http2.dart';
import 'get_virtual_node_spec_listener_timeout_tcp.dart';

class const GetVirtualNodeSpecListenerTimeout({
  /// Timeouts for gRPC listeners. See `spec.listener.timeout.grpc` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTimeoutGrpc>>
  grpcs,

  /// Timeouts for HTTP2 listeners. See `spec.listener.timeout.http2` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTimeoutHttp2>>
  http2s,

  /// Timeouts for HTTP listeners. See `spec.listener.timeout.http` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTimeoutHttp>>
  https,

  /// Timeouts for TCP listeners. See `spec.listener.timeout.tcp` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTimeoutTcp>> tcps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpcs':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTimeoutGrpc>,
            List<Map<String, dynamic>>
          >(
            grpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTimeoutGrpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'http2s':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTimeoutHttp2>,
            List<Map<String, dynamic>>
          >(
            http2s,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTimeoutHttp2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'https':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTimeoutHttp>,
            List<Map<String, dynamic>>
          >(
            https,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTimeoutHttp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tcps':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTimeoutTcp>,
            List<Map<String, dynamic>>
          >(
            tcps,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTimeoutTcp,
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
          GetVirtualNodeSpecListenerTimeoutGrpc.fromMap,
        ),
      ),
      http2s: pulumi.decodeInput(
        map['http2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTimeoutHttp2.fromMap,
        ),
      ),
      https: pulumi.decodeInput(
        map['https'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTimeoutHttp.fromMap,
        ),
      ),
      tcps: pulumi.decodeInput(
        map['tcps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTimeoutTcp.fromMap,
        ),
      ),
    );
  }
}
