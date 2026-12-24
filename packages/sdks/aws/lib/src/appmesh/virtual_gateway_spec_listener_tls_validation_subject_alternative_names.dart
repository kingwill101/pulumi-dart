// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_listener_tls_validation_subject_alternative_names_match.dart';

class const VirtualGatewaySpecListenerTlsValidationSubjectAlternativeNames({
  /// Criteria for determining a SAN's match.
  required final pulumi.Input<
    VirtualGatewaySpecListenerTlsValidationSubjectAlternativeNamesMatch
  >
  match,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'match':
          pulumi.Input.mapInputValue<
            VirtualGatewaySpecListenerTlsValidationSubjectAlternativeNamesMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      match: pulumi.decodeObjectInput(
        map['match'],
        VirtualGatewaySpecListenerTlsValidationSubjectAlternativeNamesMatch
            .fromMap,
      ),
    );
  }
}
