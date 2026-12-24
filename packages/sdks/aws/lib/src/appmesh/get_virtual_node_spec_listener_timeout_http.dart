// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_listener_timeout_http_idle.dart';
import 'get_virtual_node_spec_listener_timeout_http_per_request.dart';

class const GetVirtualNodeSpecListenerTimeoutHttp({
  /// Idle timeout. See `spec.listener.timeout.tcp.idle` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTimeoutHttpIdle>>
  idles,

  /// Per request timeout. See `spec.listener.timeout.http2.per_request` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecListenerTimeoutHttpPerRequest>
  >
  perRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idles':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTimeoutHttpIdle>,
            List<Map<String, dynamic>>
          >(
            idles,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTimeoutHttpIdle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'perRequests':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTimeoutHttpPerRequest>,
            List<Map<String, dynamic>>
          >(
            perRequests,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTimeoutHttpPerRequest,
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
          GetVirtualNodeSpecListenerTimeoutHttpIdle.fromMap,
        ),
      ),
      perRequests: pulumi.decodeInput(
        map['perRequests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTimeoutHttpPerRequest.fromMap,
        ),
      ),
    );
  }
}
