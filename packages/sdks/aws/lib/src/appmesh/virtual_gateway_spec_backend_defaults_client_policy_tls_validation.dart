// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_backend_defaults_client_policy_tls_validation_subject_alternative_names.dart';
import 'virtual_gateway_spec_backend_defaults_client_policy_tls_validation_trust.dart';

class const VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidation({
  /// SANs for a virtual gateway's listener's TLS validation context.
  final pulumi.Input<
    VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidationSubjectAlternativeNames?
  >?
  subjectAlternativeNames,

  /// TLS validation context trust.
  required final pulumi.Input<
    VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidationTrust
  >
  trust,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subjectAlternativeNames':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidationSubjectAlternativeNames,
            Map<String, dynamic>
          >(subjectAlternativeNames, (value) => value.toMap()),
      'trust':
          pulumi.Input.mapInputValue<
            VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidationTrust,
            Map<String, dynamic>
          >(trust, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subjectAlternativeNames: pulumi.decodeOptionalObjectInput(
        map['subjectAlternativeNames'],
        VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidationSubjectAlternativeNames
            .fromMap,
      ),
      trust: pulumi.decodeObjectInput(
        map['trust'],
        VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidationTrust.fromMap,
      ),
    );
  }
}
