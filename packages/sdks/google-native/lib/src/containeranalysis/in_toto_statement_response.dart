// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'in_toto_provenance_response.dart';
import 'slsa_provenance_response.dart';
import 'slsa_provenance_zero_two_response.dart';
import 'subject_response.dart';

/// Spec defined at https://github.com/in-toto/attestation/tree/main/spec#statement The serialized InTotoStatement will be stored as Envelope.payload. Envelope.payloadType is always "application/vnd.in-toto+json".
class const InTotoStatementResponse({
  /// `https://slsa.dev/provenance/v0.1` for SlsaProvenance.
  required final pulumi.Input<String> predicateType,
  required final pulumi.Input<InTotoProvenanceResponse> provenance,
  required final pulumi.Input<SlsaProvenanceResponse> slsaProvenance,
  required final pulumi.Input<SlsaProvenanceZeroTwoResponse>
  slsaProvenanceZeroTwo,
  required final pulumi.Input<List<SubjectResponse>> subject,

  /// Always `https://in-toto.io/Statement/v0.1`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predicateType': predicateType,
      'provenance':
          pulumi.Input.mapInputValue<
            InTotoProvenanceResponse,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
      'slsaProvenance':
          pulumi.Input.mapInputValue<
            SlsaProvenanceResponse,
            Map<String, dynamic>
          >(slsaProvenance, (value) => value.toMap()),
      'slsaProvenanceZeroTwo':
          pulumi.Input.mapInputValue<
            SlsaProvenanceZeroTwoResponse,
            Map<String, dynamic>
          >(slsaProvenanceZeroTwo, (value) => value.toMap()),
      'subject':
          pulumi.Input.mapInputValue<
            List<SubjectResponse>,
            List<Map<String, dynamic>>
          >(
            subject,
            (value) =>
                pulumi.Input.encodeList<SubjectResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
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
        InTotoProvenanceResponse.fromMap,
      ),
      slsaProvenance: pulumi.decodeObjectInput(
        map['slsaProvenance'],
        SlsaProvenanceResponse.fromMap,
      ),
      slsaProvenanceZeroTwo: pulumi.decodeObjectInput(
        map['slsaProvenanceZeroTwo'],
        SlsaProvenanceZeroTwoResponse.fromMap,
      ),
      subject: pulumi.decodeInput(
        map['subject'],
        (value) => pulumi.decodeObjectList(value, SubjectResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
