// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_listener_timeout_tcp_idle.dart';

class const GetVirtualNodeSpecListenerTimeoutTcp({
  /// Idle timeout. See `spec.listener.timeout.tcp.idle` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTimeoutTcpIdle>>
  idles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idles':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTimeoutTcpIdle>,
            List<Map<String, dynamic>>
          >(
            idles,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTimeoutTcpIdle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idles: pulumi.decodeInput(
        map['idles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTimeoutTcpIdle.fromMap,
        ),
      ),
    );
  }
}
