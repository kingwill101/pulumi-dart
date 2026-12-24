// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_backend_default_client_policy_tl_validation_subject_alternative_name_match.dart';

class const GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationSubjectAlternativeName({
  /// Criteria for determining a SAN's match. See `spec.listener.tls.validation.subject_alternative_names.match` Block for details.
  required final pulumi.Input<
    List<
      GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationSubjectAlternativeNameMatch
    >
  >
  matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matches':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationSubjectAlternativeNameMatch
            >,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationSubjectAlternativeNameMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matches: pulumi.decodeInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecBackendDefaultClientPolicyTlValidationSubjectAlternativeNameMatch
              .fromMap,
        ),
      ),
    );
  }
}
