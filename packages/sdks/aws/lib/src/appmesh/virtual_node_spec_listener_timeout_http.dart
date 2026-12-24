// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_listener_timeout_http_idle.dart';
import 'virtual_node_spec_listener_timeout_http_per_request.dart';

class const VirtualNodeSpecListenerTimeoutHttp({
  /// Idle timeout. An idle timeout bounds the amount of time that a connection may be idle. See `spec.listener.timeout.tcp.idle` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerTimeoutHttpIdle?>? idle,

  /// Per request timeout. See `spec.listener.timeout.http2.per_request` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerTimeoutHttpPerRequest?>? perRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idle':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerTimeoutHttpIdle,
            Map<String, dynamic>
          >(idle, (value) => value.toMap()),
      'perRequest':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerTimeoutHttpPerRequest,
            Map<String, dynamic>
          >(perRequest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idle: pulumi.decodeOptionalObjectInput(
        map['idle'],
        VirtualNodeSpecListenerTimeoutHttpIdle.fromMap,
      ),
      perRequest: pulumi.decodeOptionalObjectInput(
        map['perRequest'],
        VirtualNodeSpecListenerTimeoutHttpPerRequest.fromMap,
      ),
    );
  }
}
