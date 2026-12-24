// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_backend_defaults_client_policy_tls_certificate.dart';
import 'virtual_node_spec_backend_defaults_client_policy_tls_validation.dart';

class const VirtualNodeSpecBackendDefaultsClientPolicyTls({
  /// Listener's TLS certificate. See `spec.listener.tls.certificate` Block for details.
  final pulumi.Input<VirtualNodeSpecBackendDefaultsClientPolicyTlsCertificate?>?
  certificate,

  /// Whether the policy is enforced. Default is `true`.
  final pulumi.Input<bool?>? enforce,

  /// One or more ports that the policy is enforced for.
  final pulumi.Input<List<int>?>? ports,

  /// Listener's TLS validation context. See `spec.listener.tls.validation` Block for details.
  required final pulumi.Input<
    VirtualNodeSpecBackendDefaultsClientPolicyTlsValidation
  >
  validation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecBackendDefaultsClientPolicyTlsCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'enforce': ?enforce,
      'ports': ?ports,
      'validation':
          pulumi.Input.mapInputValue<
            VirtualNodeSpecBackendDefaultsClientPolicyTlsValidation,
            Map<String, dynamic>
          >(validation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalObjectInput(
        map['certificate'],
        VirtualNodeSpecBackendDefaultsClientPolicyTlsCertificate.fromMap,
      ),
      enforce: pulumi.decodeOptionalInput(map['enforce'], pulumi.decodeBool),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      validation: pulumi.decodeObjectInput(
        map['validation'],
        VirtualNodeSpecBackendDefaultsClientPolicyTlsValidation.fromMap,
      ),
    );
  }
}
