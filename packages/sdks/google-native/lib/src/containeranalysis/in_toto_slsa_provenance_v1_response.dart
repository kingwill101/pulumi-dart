// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slsa_provenance_v1_response.dart';
import 'subject_response.dart';

class const InTotoSlsaProvenanceV1Response({
  required final pulumi.Input<SlsaProvenanceV1Response> predicate,
  required final pulumi.Input<String> predicateType,
  required final pulumi.Input<List<SubjectResponse>> subject,

  /// InToto spec defined at https://github.com/in-toto/attestation/tree/main/spec#statement
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predicate':
          pulumi.Input.mapInputValue<
            SlsaProvenanceV1Response,
            Map<String, dynamic>
          >(predicate, (value) => value.toMap()),
      'predicateType': predicateType,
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
      predicate: pulumi.decodeObjectInput(
        map['predicate'],
        SlsaProvenanceV1Response.fromMap,
      ),
      predicateType: pulumi.decodeInput(
        map['predicateType'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeInput(
        map['subject'],
        (value) => pulumi.decodeObjectList(value, SubjectResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
