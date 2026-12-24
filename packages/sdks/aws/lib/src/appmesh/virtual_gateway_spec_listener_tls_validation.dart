// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_listener_tls_validation_subject_alternative_names.dart';
import 'virtual_gateway_spec_listener_tls_validation_trust.dart';

class const VirtualGatewaySpecListenerTlsValidation({
  /// SANs for a virtual gateway's listener's TLS validation context.
  final pulumi.Input<
    VirtualGatewaySpecListenerTlsValidationSubjectAlternativeNames?
  >?
  subjectAlternativeNames,

  /// TLS validation context trust.
  required final pulumi.Input<VirtualGatewaySpecListenerTlsValidationTrust>
  trust,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subjectAlternativeNames':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerTlsValidationSubjectAlternativeNames,
            Map<String, dynamic>
          >(subjectAlternativeNames, (value) => value.toMap()),
      'trust':
          pulumi.Input.mapInputValue<
            VirtualGatewaySpecListenerTlsValidationTrust,
            Map<String, dynamic>
          >(trust, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subjectAlternativeNames: pulumi.decodeOptionalObjectInput(
        map['subjectAlternativeNames'],
        VirtualGatewaySpecListenerTlsValidationSubjectAlternativeNames.fromMap,
      ),
      trust: pulumi.decodeObjectInput(
        map['trust'],
        VirtualGatewaySpecListenerTlsValidationTrust.fromMap,
      ),
    );
  }
}
