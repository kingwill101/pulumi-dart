// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sbom_reference_intoto_predicate_response_containeranalysis_v1beta1.dart';
import 'subject_response_containeranalysis_v1beta1.dart';

/// The actual payload that contains the SBOM Reference data. The payload follows the intoto statement specification. See https://github.com/in-toto/attestation/blob/main/spec/v1.0/statement.md for more details.
class const SbomReferenceIntotoPayloadResponseContaineranalysisV1beta1({
  /// Additional parameters of the Predicate. Includes the actual data about the SBOM.
  required final pulumi.Input<
    SbomReferenceIntotoPredicateResponseContaineranalysisV1beta1
  >
  predicate,

  /// URI identifying the type of the Predicate.
  required final pulumi.Input<String> predicateType,

  /// Set of software artifacts that the attestation applies to. Each element represents a single software artifact.
  required final pulumi.Input<List<SubjectResponseContaineranalysisV1beta1>>
  subject,

  /// Identifier for the schema of the Statement.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predicate':
          pulumi.Input.mapInputValue<
            SbomReferenceIntotoPredicateResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(predicate, (value) => value.toMap()),
      'predicateType': predicateType,
      'subject':
          pulumi.Input.mapInputValue<
            List<SubjectResponseContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            subject,
            (value) =>
                pulumi.Input.encodeList<
                  SubjectResponseContaineranalysisV1beta1,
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
        SbomReferenceIntotoPredicateResponseContaineranalysisV1beta1.fromMap,
      ),
      predicateType: pulumi.decodeInput(
        map['predicateType'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeInput(
        map['subject'],
        (value) => pulumi.decodeObjectList(
          value,
          SubjectResponseContaineranalysisV1beta1.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
