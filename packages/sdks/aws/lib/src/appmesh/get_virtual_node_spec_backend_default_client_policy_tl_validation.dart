// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_backend_default_client_policy_tl_validation_subject_alternative_name.dart';
import 'get_virtual_node_spec_backend_default_client_policy_tl_validation_trust.dart';

class const GetVirtualNodeSpecBackendDefaultClientPolicyTlValidation({
  /// SANs for a TLS validation context. See `spec.listener.tls.validation.subject_alternative_names` Block for details.
  required final pulumi.Input<
    List<
      GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationSubjectAlternativeName
    >
  >
  subjectAlternativeNames,

  /// TLS validation context trust. See `spec.listener.tls.validation.trust` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationTrust>
  >
  trusts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subjectAlternativeNames':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationSubjectAlternativeName
            >,
            List<Map<String, dynamic>>
          >(
            subjectAlternativeNames,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationSubjectAlternativeName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trusts':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationTrust>,
            List<Map<String, dynamic>>
          >(
            trusts,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationTrust,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subjectAlternativeNames: pulumi.decodeInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationSubjectAlternativeName
              .fromMap,
        ),
      ),
      trusts: pulumi.decodeInput(
        map['trusts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationTrust.fromMap,
        ),
      ),
    );
  }
}
