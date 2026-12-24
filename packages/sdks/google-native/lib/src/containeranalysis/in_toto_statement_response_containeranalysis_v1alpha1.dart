// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'in_toto_provenance_response_containeranalysis_v1alpha1.dart';
import 'slsa_provenance_response_containeranalysis_v1alpha1.dart';
import 'slsa_provenance_zero_two_response_containeranalysis_v1alpha1.dart';
import 'subject_response_containeranalysis_v1alpha1.dart';

/// Spec defined at https://github.com/in-toto/attestation/tree/main/spec#statement The serialized InTotoStatement will be stored as Envelope.payload. Envelope.payloadType is always "application/vnd.in-toto+json".
class const InTotoStatementResponseContaineranalysisV1alpha1({
  /// "https://slsa.dev/provenance/v0.1" for SlsaProvenance.
  required final pulumi.Input<String> predicateType,

  /// Generic Grafeas provenance.
  required final pulumi.Input<InTotoProvenanceResponseContaineranalysisV1alpha1>
  provenance,

  /// SLSA 0.1 provenance.
  required final pulumi.Input<SlsaProvenanceResponseContaineranalysisV1alpha1>
  slsaProvenance,

  /// SLSA 0.2 provenance.
  required final pulumi.Input<
    SlsaProvenanceZeroTwoResponseContaineranalysisV1alpha1
  >
  slsaProvenanceZeroTwo,

  /// subject is the subjects of the intoto statement
  required final pulumi.Input<List<SubjectResponseContaineranalysisV1alpha1>>
  subject,

  /// Always "https://in-toto.io/Statement/v0.1".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predicateType': predicateType,
      'provenance':
          pulumi.Input.mapInputValue<
            InTotoProvenanceResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
      'slsaProvenance':
          pulumi.Input.mapInputValue<
            SlsaProvenanceResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(slsaProvenance, (value) => value.toMap()),
      'slsaProvenanceZeroTwo':
          pulumi.Input.mapInputValue<
            SlsaProvenanceZeroTwoResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(slsaProvenanceZeroTwo, (value) => value.toMap()),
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
      predicateType: pulumi.decodeInput(
        map['predicateType'],
        pulumi.decodeString,
      ),
      provenance: pulumi.decodeObjectInput(
        map['provenance'],
        InTotoProvenanceResponseContaineranalysisV1alpha1.fromMap,
      ),
      slsaProvenance: pulumi.decodeObjectInput(
        map['slsaProvenance'],
        SlsaProvenanceResponseContaineranalysisV1alpha1.fromMap,
      ),
      slsaProvenanceZeroTwo: pulumi.decodeObjectInput(
        map['slsaProvenanceZeroTwo'],
        SlsaProvenanceZeroTwoResponseContaineranalysisV1alpha1.fromMap,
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
