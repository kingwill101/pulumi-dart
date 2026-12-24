// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_backend_defaults_client_policy_tls.dart';

class const VirtualGatewaySpecBackendDefaultsClientPolicy({
  /// TLS client policy. See `spec.backend_defaults.client_policy.tls` Block for details.
  final pulumi.Input<VirtualGatewaySpecBackendDefaultsClientPolicyTls?>? tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecBackendDefaultsClientPolicyTls,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tls: pulumi.decodeOptionalObjectInput(
        map['tls'],
        VirtualGatewaySpecBackendDefaultsClientPolicyTls.fromMap,
      ),
    );
  }
}
