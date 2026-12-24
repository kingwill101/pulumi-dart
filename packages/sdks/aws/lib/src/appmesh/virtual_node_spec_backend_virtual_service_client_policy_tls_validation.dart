// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_backend_virtual_service_client_policy_tls_validation_subject_alternative_names.dart';
import 'virtual_node_spec_backend_virtual_service_client_policy_tls_validation_trust.dart';

class const VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidation({
  /// SANs for a TLS validation context. See `spec.listener.tls.validation.subject_alternative_names` Block for details.
  final pulumi.Input<
    VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationSubjectAlternativeNames?
  >?
  subjectAlternativeNames,

  /// TLS validation context trust. See `spec.listener.tls.validation.trust` Block for details.
  required final pulumi.Input<
    VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrust
  >
  trust,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subjectAlternativeNames':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationSubjectAlternativeNames,
            Map<String, dynamic>
          >(subjectAlternativeNames, (value) => value.toMap()),
      'trust':
          pulumi.Input.mapInputValue<
            VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrust,
            Map<String, dynamic>
          >(trust, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subjectAlternativeNames: pulumi.decodeOptionalObjectInput(
        map['subjectAlternativeNames'],
        VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationSubjectAlternativeNames
            .fromMap,
      ),
      trust: pulumi.decodeObjectInput(
        map['trust'],
        VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrust
            .fromMap,
      ),
    );
  }
}
