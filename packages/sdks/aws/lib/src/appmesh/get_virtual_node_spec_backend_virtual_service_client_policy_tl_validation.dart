// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_backend_virtual_service_client_policy_tl_validation_subject_alternative_name.dart';
import 'get_virtual_node_spec_backend_virtual_service_client_policy_tl_validation_trust.dart';

class const GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidation({
  /// SANs for a TLS validation context. See `spec.listener.tls.validation.subject_alternative_names` Block for details.
  required final pulumi.Input<
    List<
      GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidationSubjectAlternativeName
    >
  >
  subjectAlternativeNames,

  /// TLS validation context trust. See `spec.listener.tls.validation.trust` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidationTrust>
  >
  trusts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subjectAlternativeNames':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidationSubjectAlternativeName
            >,
            List<Map<String, dynamic>>
          >(
            subjectAlternativeNames,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidationSubjectAlternativeName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trusts':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidationTrust
            >,
            List<Map<String, dynamic>>
          >(
            trusts,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidationTrust,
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
          GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidationSubjectAlternativeName
              .fromMap,
        ),
      ),
      trusts: pulumi.decodeInput(
        map['trusts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidationTrust
              .fromMap,
        ),
      ),
    );
  }
}
