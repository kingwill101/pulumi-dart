// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sbom_reference_intoto_predicate_containeranalysis_v1beta1.dart';
import 'subject_containeranalysis_v1beta1.dart';

/// The actual payload that contains the SBOM Reference data. The payload follows the intoto statement specification. See https://github.com/in-toto/attestation/blob/main/spec/v1.0/statement.md for more details.
class const SbomReferenceIntotoPayloadContaineranalysisV1beta1({
  /// Additional parameters of the Predicate. Includes the actual data about the SBOM.
  final pulumi.Input<SbomReferenceIntotoPredicateContaineranalysisV1beta1?>?
  predicate,

  /// URI identifying the type of the Predicate.
  final pulumi.Input<String?>? predicateType,

  /// Set of software artifacts that the attestation applies to. Each element represents a single software artifact.
  final pulumi.Input<List<SubjectContaineranalysisV1beta1>?>? subject,

  /// Identifier for the schema of the Statement.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predicate':
          ?pulumi.Input.mapOptionalInputValue<
            SbomReferenceIntotoPredicateContaineranalysisV1beta1,
            Map<String, dynamic>
          >(predicate, (value) => value.toMap()),
      'predicateType': ?predicateType,
      'subject':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubjectContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            subject,
            (value) =>
                pulumi.Input.encodeList<
                  SubjectContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predicate: pulumi.decodeOptionalObjectInput(
        map['predicate'],
        SbomReferenceIntotoPredicateContaineranalysisV1beta1.fromMap,
      ),
      predicateType: pulumi.decodeOptionalInput(
        map['predicateType'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeOptionalInput(
        map['subject'],
        (value) => pulumi.decodeObjectList(
          value,
          SubjectContaineranalysisV1beta1.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
