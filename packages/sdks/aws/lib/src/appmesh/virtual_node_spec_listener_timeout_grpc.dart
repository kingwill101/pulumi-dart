// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_listener_timeout_grpc_idle.dart';
import 'virtual_node_spec_listener_timeout_grpc_per_request.dart';

class const VirtualNodeSpecListenerTimeoutGrpc({
  /// Idle timeout. An idle timeout bounds the amount of time that a connection may be idle. See `spec.listener.timeout.tcp.idle` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerTimeoutGrpcIdle?>? idle,

  /// Per request timeout. See `spec.listener.timeout.http2.per_request` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerTimeoutGrpcPerRequest?>? perRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idle':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerTimeoutGrpcIdle,
            Map<String, dynamic>
          >(idle, (value) => value.toMap()),
      'perRequest':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerTimeoutGrpcPerRequest,
            Map<String, dynamic>
          >(perRequest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idle: pulumi.decodeOptionalObjectInput(
        map['idle'],
        VirtualNodeSpecListenerTimeoutGrpcIdle.fromMap,
      ),
      perRequest: pulumi.decodeOptionalObjectInput(
        map['perRequest'],
        VirtualNodeSpecListenerTimeoutGrpcPerRequest.fromMap,
      ),
    );
  }
}
