// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_backend_virtual_service_client_policy_tl.dart';

class const GetVirtualNodeSpecBackendVirtualServiceClientPolicy({
  /// TLS properties for the listener. See `spec.listener.tls` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecBackendVirtualServiceClientPolicyTl>
  >
  tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tls':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecBackendVirtualServiceClientPolicyTl>,
            List<Map<String, dynamic>>
          >(
            tls,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendVirtualServiceClientPolicyTl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tls: pulumi.decodeInput(
        map['tls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecBackendVirtualServiceClientPolicyTl.fromMap,
        ),
      ),
    );
  }
}
