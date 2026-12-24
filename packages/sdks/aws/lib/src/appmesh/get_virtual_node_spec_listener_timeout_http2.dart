// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_listener_timeout_http2_idle.dart';
import 'get_virtual_node_spec_listener_timeout_http2_per_request.dart';

class const GetVirtualNodeSpecListenerTimeoutHttp2({
  /// Idle timeout. See `spec.listener.timeout.tcp.idle` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTimeoutHttp2Idle>>
  idles,

  /// Per request timeout. See `spec.listener.timeout.http2.per_request` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecListenerTimeoutHttp2PerRequest>
  >
  perRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idles':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTimeoutHttp2Idle>,
            List<Map<String, dynamic>>
          >(
            idles,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTimeoutHttp2Idle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'perRequests':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTimeoutHttp2PerRequest>,
            List<Map<String, dynamic>>
          >(
            perRequests,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTimeoutHttp2PerRequest,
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
          GetVirtualNodeSpecListenerTimeoutHttp2Idle.fromMap,
        ),
      ),
      perRequests: pulumi.decodeInput(
        map['perRequests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTimeoutHttp2PerRequest.fromMap,
        ),
      ),
    );
  }
}
