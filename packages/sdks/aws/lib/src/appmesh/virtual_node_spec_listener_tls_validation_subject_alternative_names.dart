// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_listener_tls_validation_subject_alternative_names_match.dart';

class const VirtualNodeSpecListenerTlsValidationSubjectAlternativeNames({
  /// Criteria for determining a SAN's match. See `spec.listener.tls.validation.subject_alternative_names.match` Block for details.
  required final pulumi.Input<
    VirtualNodeSpecListenerTlsValidationSubjectAlternativeNamesMatch
  >
  match,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'match':
          pulumi.Input.mapInputValue<
            VirtualNodeSpecListenerTlsValidationSubjectAlternativeNamesMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      match: pulumi.decodeObjectInput(
        map['match'],
        VirtualNodeSpecListenerTlsValidationSubjectAlternativeNamesMatch
            .fromMap,
      ),
    );
  }
}
