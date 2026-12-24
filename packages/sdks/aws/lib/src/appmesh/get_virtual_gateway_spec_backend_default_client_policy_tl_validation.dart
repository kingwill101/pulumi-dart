// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_backend_default_client_policy_tl_validation_subject_alternative_name.dart';
import 'get_virtual_gateway_spec_backend_default_client_policy_tl_validation_trust.dart';

class const GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidation({
  required final pulumi.Input<
    List<
      GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationSubjectAlternativeName
    >
  >
  subjectAlternativeNames,
  required final pulumi.Input<
    List<GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrust>
  >
  trusts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subjectAlternativeNames':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationSubjectAlternativeName
            >,
            List<Map<String, dynamic>>
          >(
            subjectAlternativeNames,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationSubjectAlternativeName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trusts':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrust
            >,
            List<Map<String, dynamic>>
          >(
            trusts,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrust,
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
          GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationSubjectAlternativeName
              .fromMap,
        ),
      ),
      trusts: pulumi.decodeInput(
        map['trusts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrust
              .fromMap,
        ),
      ),
    );
  }
}
