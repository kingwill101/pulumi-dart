// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_backend_defaults_client_policy_tls_validation_subject_alternative_names_match.dart';

class const VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidationSubjectAlternativeNames({
  /// Criteria for determining a SAN's match.
  required final pulumi.Input<
    VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidationSubjectAlternativeNamesMatch
  >
  match,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'match':
          pulumi.Input.mapInputValue<
            VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidationSubjectAlternativeNamesMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      match: pulumi.decodeObjectInput(
        map['match'],
        VirtualGatewaySpecBackendDefaultsClientPolicyTlsValidationSubjectAlternativeNamesMatch
            .fromMap,
      ),
    );
  }
}
