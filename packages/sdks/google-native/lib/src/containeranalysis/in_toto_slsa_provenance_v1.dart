// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slsa_provenance_v1.dart';
import 'subject.dart';

class const InTotoSlsaProvenanceV1({
  final pulumi.Input<SlsaProvenanceV1?>? predicate,
  final pulumi.Input<String?>? predicateType,
  final pulumi.Input<List<Subject>?>? subject,

  /// InToto spec defined at https://github.com/in-toto/attestation/tree/main/spec#statement
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predicate':
          ?pulumi.Input.mapOptionalInputValue<
            SlsaProvenanceV1,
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
        SlsaProvenanceV1.fromMap,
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
