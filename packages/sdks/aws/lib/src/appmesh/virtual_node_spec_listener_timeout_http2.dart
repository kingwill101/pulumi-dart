// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_listener_timeout_http2_idle.dart';
import 'virtual_node_spec_listener_timeout_http2_per_request.dart';

class const VirtualNodeSpecListenerTimeoutHttp2({
  /// Idle timeout. An idle timeout bounds the amount of time that a connection may be idle. See `spec.listener.timeout.tcp.idle` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerTimeoutHttp2Idle?>? idle,

  /// Per request timeout. See `spec.listener.timeout.http2.per_request` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerTimeoutHttp2PerRequest?>?
  perRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idle':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerTimeoutHttp2Idle,
            Map<String, dynamic>
          >(idle, (value) => value.toMap()),
      'perRequest':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerTimeoutHttp2PerRequest,
            Map<String, dynamic>
          >(perRequest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idle: pulumi.decodeOptionalObjectInput(
        map['idle'],
        VirtualNodeSpecListenerTimeoutHttp2Idle.fromMap,
      ),
      perRequest: pulumi.decodeOptionalObjectInput(
        map['perRequest'],
        VirtualNodeSpecListenerTimeoutHttp2PerRequest.fromMap,
      ),
    );
  }
}
