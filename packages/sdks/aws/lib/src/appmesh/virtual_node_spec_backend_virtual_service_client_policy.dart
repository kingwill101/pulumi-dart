// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_backend_virtual_service_client_policy_tls.dart';

class const VirtualNodeSpecBackendVirtualServiceClientPolicy({
  /// TLS properties for the listener. See `spec.listener.tls` Block for details.
  final pulumi.Input<VirtualNodeSpecBackendVirtualServiceClientPolicyTls?>? tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecBackendVirtualServiceClientPolicyTls,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tls: pulumi.decodeOptionalObjectInput(
        map['tls'],
        VirtualNodeSpecBackendVirtualServiceClientPolicyTls.fromMap,
      ),
    );
  }
}
