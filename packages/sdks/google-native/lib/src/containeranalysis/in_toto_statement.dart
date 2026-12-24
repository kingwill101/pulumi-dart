// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'in_toto_provenance.dart';
import 'slsa_provenance.dart';
import 'slsa_provenance_zero_two.dart';
import 'subject.dart';

/// Spec defined at https://github.com/in-toto/attestation/tree/main/spec#statement The serialized InTotoStatement will be stored as Envelope.payload. Envelope.payloadType is always "application/vnd.in-toto+json".
class const InTotoStatement({
  /// `https://slsa.dev/provenance/v0.1` for SlsaProvenance.
  final pulumi.Input<String?>? predicateType,
  final pulumi.Input<InTotoProvenance?>? provenance,
  final pulumi.Input<SlsaProvenance?>? slsaProvenance,
  final pulumi.Input<SlsaProvenanceZeroTwo?>? slsaProvenanceZeroTwo,
  final pulumi.Input<List<Subject>?>? subject,

  /// Always `https://in-toto.io/Statement/v0.1`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predicateType': ?predicateType,
      'provenance':
          ?pulumi.Input.mapOptionalInputValue<
            InTotoProvenance,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
      'slsaProvenance':
          ?pulumi.Input.mapOptionalInputValue<
            SlsaProvenance,
            Map<String, dynamic>
          >(slsaProvenance, (value) => value.toMap()),
      'slsaProvenanceZeroTwo':
          ?pulumi.Input.mapOptionalInputValue<
            SlsaProvenanceZeroTwo,
            Map<String, dynamic>
          >(slsaProvenanceZeroTwo, (value) => value.toMap()),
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
      predicateType: pulumi.decodeOptionalInput(
        map['predicateType'],
        pulumi.decodeString,
      ),
      provenance: pulumi.decodeOptionalObjectInput(
        map['provenance'],
        InTotoProvenance.fromMap,
      ),
      slsaProvenance: pulumi.decodeOptionalObjectInput(
        map['slsaProvenance'],
        SlsaProvenance.fromMap,
      ),
      slsaProvenanceZeroTwo: pulumi.decodeOptionalObjectInput(
        map['slsaProvenanceZeroTwo'],
        SlsaProvenanceZeroTwo.fromMap,
      ),
      subject: pulumi.decodeOptionalInput(
        map['subject'],
        (value) => pulumi.decodeObjectList(value, Subject.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
