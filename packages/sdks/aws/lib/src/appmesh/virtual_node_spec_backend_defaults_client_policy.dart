// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_backend_defaults_client_policy_tls.dart';

class const VirtualNodeSpecBackendDefaultsClientPolicy({
  /// TLS properties for the listener. See `spec.listener.tls` Block for details.
  final pulumi.Input<VirtualNodeSpecBackendDefaultsClientPolicyTls?>? tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecBackendDefaultsClientPolicyTls,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tls: pulumi.decodeOptionalObjectInput(
        map['tls'],
        VirtualNodeSpecBackendDefaultsClientPolicyTls.fromMap,
      ),
    );
  }
}
