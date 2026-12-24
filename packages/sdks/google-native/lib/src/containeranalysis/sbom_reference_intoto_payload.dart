// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sbom_reference_intoto_predicate.dart';
import 'subject.dart';

/// The actual payload that contains the SBOM Reference data. The payload follows the intoto statement specification. See https://github.com/in-toto/attestation/blob/main/spec/v1.0/statement.md for more details.
class const SbomReferenceIntotoPayload({
  /// Additional parameters of the Predicate. Includes the actual data about the SBOM.
  final pulumi.Input<SbomReferenceIntotoPredicate?>? predicate,

  /// URI identifying the type of the Predicate.
  final pulumi.Input<String?>? predicateType,

  /// Set of software artifacts that the attestation applies to. Each element represents a single software artifact.
  final pulumi.Input<List<Subject>?>? subject,

  /// Identifier for the schema of the Statement.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predicate':
          ?pulumi.Input.mapOptionalInputValue<
            SbomReferenceIntotoPredicate,
            Map<String, dynamic>
          >(predicate, (value) => value.toMap()),
      'predicateType': ?predicateType,
      'subject':
          ?pulumi.Input.mapOptionalInputValue<
            List<Subject>,
            List<Map<String, dynamic>>
          >(
            subject,
            (value) => pulumi.Input.encodeList<Subject, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predicate: pulumi.decodeOptionalObjectInput(
        map['predicate'],
        SbomReferenceIntotoPredicate.fromMap,
      ),
      predicateType: pulumi.decodeOptionalInput(
        map['predicateType'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeOptionalInput(
        map['subject'],
        (value) => pulumi.decodeObjectList(value, Subject.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
