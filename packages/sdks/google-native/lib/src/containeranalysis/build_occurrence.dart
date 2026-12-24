// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_provenance.dart';
import 'in_toto_provenance.dart';
import 'in_toto_slsa_provenance_v1.dart';
import 'in_toto_statement.dart';

/// Details of a build occurrence.
class const BuildOccurrence({
  /// In-Toto Slsa Provenance V1 represents a slsa provenance meeting the slsa spec, wrapped in an in-toto statement. This allows for direct jsonification of a to-spec in-toto slsa statement with a to-spec slsa provenance.
  final pulumi.Input<InTotoSlsaProvenanceV1?>? inTotoSlsaProvenanceV1,

  /// Deprecated. See InTotoStatement for the replacement. In-toto Provenance representation as defined in spec.
  final pulumi.Input<InTotoProvenance?>? intotoProvenance,

  /// In-toto Statement representation as defined in spec. The intoto_statement can contain any type of provenance. The serialized payload of the statement can be stored and signed in the Occurrence's envelope.
  final pulumi.Input<InTotoStatement?>? intotoStatement,

  /// The actual provenance for the build.
  final pulumi.Input<BuildProvenance?>? provenance,

  /// Serialized JSON representation of the provenance, used in generating the build signature in the corresponding build note. After verifying the signature, `provenance_bytes` can be unmarshalled and compared to the provenance to confirm that it is unchanged. A base64-encoded string representation of the provenance bytes is used for the signature in order to interoperate with openssl which expects this format for signature verification. The serialized form is captured both to avoid ambiguity in how the provenance is marshalled to json as well to prevent incompatibilities with future changes.
  final pulumi.Input<String?>? provenanceBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inTotoSlsaProvenanceV1':
          ?pulumi.Input.mapOptionalInputValue<
            InTotoSlsaProvenanceV1,
            Map<String, dynamic>
          >(inTotoSlsaProvenanceV1, (value) => value.toMap()),
      'intotoProvenance':
          ?pulumi.Input.mapOptionalInputValue<
            InTotoProvenance,
            Map<String, dynamic>
          >(intotoProvenance, (value) => value.toMap()),
      'intotoStatement':
          ?pulumi.Input.mapOptionalInputValue<
            InTotoStatement,
            Map<String, dynamic>
          >(intotoStatement, (value) => value.toMap()),
      'provenance':
          ?pulumi.Input.mapOptionalInputValue<
            BuildProvenance,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
      'provenanceBytes': ?provenanceBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inTotoSlsaProvenanceV1: pulumi.decodeOptionalObjectInput(
        map['inTotoSlsaProvenanceV1'],
        InTotoSlsaProvenanceV1.fromMap,
      ),
      intotoProvenance: pulumi.decodeOptionalObjectInput(
        map['intotoProvenance'],
        InTotoProvenance.fromMap,
      ),
      intotoStatement: pulumi.decodeOptionalObjectInput(
        map['intotoStatement'],
        InTotoStatement.fromMap,
      ),
      provenance: pulumi.decodeOptionalObjectInput(
        map['provenance'],
        BuildProvenance.fromMap,
      ),
      provenanceBytes: pulumi.decodeOptionalInput(
        map['provenanceBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
