// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_backend_defaults_client_policy_tls_certificate.dart';
import 'virtual_gateway_spec_backend_defaults_client_policy_tls_validation.dart';

class const VirtualGatewaySpecBackendDefaultsClientPolicyTls({
  /// Listener's TLS certificate.
  final pulumi.Input<
    VirtualGatewaySpecBackendDefaultsClientPolicyTlsCertificate?
  >?
  certificate,

  /// Whether the policy is enforced. Default is `true`.
  final pulumi.Input<bool?>? enforce,

  /// One or more ports that the policy is enforced for.
  final pulumi.Input<List<int>?>? ports,

  /// Listener's TLS validation context.
  required final pulumi.Input<
    VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidation
  >
  validation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecBackendDefaultsClientPolicyTlsCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'enforce': ?enforce,
      'ports': ?ports,
      'validation':
          pulumi.Input.mapInputValue<
            VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidation,
            Map<String, dynamic>
          >(validation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalObjectInput(
        map['certificate'],
        VirtualGatewaySpecBackendDefaultsClientPolicyTlsCertificate.fromMap,
      ),
      enforce: pulumi.decodeOptionalInput(map['enforce'], pulumi.decodeBool),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      validation: pulumi.decodeObjectInput(
        map['validation'],
        VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidation.fromMap,
      ),
    );
  }
}
