// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_listener_tls_validation_subject_alternative_names.dart';
import 'virtual_node_spec_listener_tls_validation_trust.dart';

class const VirtualNodeSpecListenerTlsValidation({
  /// SANs for a TLS validation context. See `spec.listener.tls.validation.subject_alternative_names` Block for details.
  final pulumi.Input<
    VirtualNodeSpecListenerTlsValidationSubjectAlternativeNames?
  >?
  subjectAlternativeNames,

  /// TLS validation context trust. See `spec.listener.tls.validation.trust` Block for details.
  required final pulumi.Input<VirtualNodeSpecListenerTlsValidationTrust> trust,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subjectAlternativeNames':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerTlsValidationSubjectAlternativeNames,
            Map<String, dynamic>
          >(subjectAlternativeNames, (value) => value.toMap()),
      'trust':
          pulumi.Input.mapInputValue<
            VirtualNodeSpecListenerTlsValidationTrust,
            Map<String, dynamic>
          >(trust, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subjectAlternativeNames: pulumi.decodeOptionalObjectInput(
        map['subjectAlternativeNames'],
        VirtualNodeSpecListenerTlsValidationSubjectAlternativeNames.fromMap,
      ),
      trust: pulumi.decodeObjectInput(
        map['trust'],
        VirtualNodeSpecListenerTlsValidationTrust.fromMap,
      ),
    );
  }
}
