// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_listener_timeout_tcp_idle.dart';

class const VirtualNodeSpecListenerTimeoutTcp({
  /// Idle timeout. An idle timeout bounds the amount of time that a connection may be idle. See `spec.listener.timeout.tcp.idle` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerTimeoutTcpIdle?>? idle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idle':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerTimeoutTcpIdle,
            Map<String, dynamic>
          >(idle, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idle: pulumi.decodeOptionalObjectInput(
        map['idle'],
        VirtualNodeSpecListenerTimeoutTcpIdle.fromMap,
      ),
    );
  }
}
