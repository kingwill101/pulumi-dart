// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_listener_tl_validation_subject_alternative_name.dart';
import 'get_virtual_node_spec_listener_tl_validation_trust.dart';

class const GetVirtualNodeSpecListenerTlValidation({
  /// SANs for a TLS validation context. See `spec.listener.tls.validation.subject_alternative_names` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecListenerTlValidationSubjectAlternativeName>
  >
  subjectAlternativeNames,

  /// TLS validation context trust. See `spec.listener.tls.validation.trust` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListenerTlValidationTrust>>
  trusts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subjectAlternativeNames':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTlValidationSubjectAlternativeName>,
            List<Map<String, dynamic>>
          >(
            subjectAlternativeNames,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTlValidationSubjectAlternativeName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trusts':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerTlValidationTrust>,
            List<Map<String, dynamic>>
          >(
            trusts,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerTlValidationTrust,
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
          GetVirtualNodeSpecListenerTlValidationSubjectAlternativeName.fromMap,
        ),
      ),
      trusts: pulumi.decodeInput(
        map['trusts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerTlValidationTrust.fromMap,
        ),
      ),
    );
  }
}
