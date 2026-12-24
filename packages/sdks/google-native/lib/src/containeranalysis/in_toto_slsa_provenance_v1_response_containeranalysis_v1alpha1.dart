// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slsa_provenance_v1_response_containeranalysis_v1alpha1.dart';
import 'subject_response_containeranalysis_v1alpha1.dart';

class const InTotoSlsaProvenanceV1ResponseContaineranalysisV1alpha1({
  required final pulumi.Input<SlsaProvenanceV1ResponseContaineranalysisV1alpha1>
  predicate,
  required final pulumi.Input<String> predicateType,
  required final pulumi.Input<List<SubjectResponseContaineranalysisV1alpha1>>
  subject,

  /// InToto spec defined at https://github.com/in-toto/attestation/tree/main/spec#statement
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predicate':
          pulumi.Input.mapInputValue<
            SlsaProvenanceV1ResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(predicate, (value) => value.toMap()),
      'predicateType': predicateType,
      'subject':
          pulumi.Input.mapInputValue<
            List<SubjectResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            subject,
            (value) =>
                pulumi.Input.encodeList<
                  SubjectResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predicate: pulumi.decodeObjectInput(
        map['predicate'],
        SlsaProvenanceV1ResponseContaineranalysisV1alpha1.fromMap,
      ),
      predicateType: pulumi.decodeInput(
        map['predicateType'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeInput(
        map['subject'],
        (value) => pulumi.decodeObjectList(
          value,
          SubjectResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
