// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_provenance_response.dart';
import 'in_toto_provenance_response.dart';
import 'in_toto_slsa_provenance_v1_response.dart';
import 'in_toto_statement_response.dart';

/// Details of a build occurrence.
class const BuildOccurrenceResponse({
  /// In-Toto Slsa Provenance V1 represents a slsa provenance meeting the slsa spec, wrapped in an in-toto statement. This allows for direct jsonification of a to-spec in-toto slsa statement with a to-spec slsa provenance.
  required final pulumi.Input<InTotoSlsaProvenanceV1Response>
  inTotoSlsaProvenanceV1,

  /// Deprecated. See InTotoStatement for the replacement. In-toto Provenance representation as defined in spec.
  required final pulumi.Input<InTotoProvenanceResponse> intotoProvenance,

  /// In-toto Statement representation as defined in spec. The intoto_statement can contain any type of provenance. The serialized payload of the statement can be stored and signed in the Occurrence's envelope.
  required final pulumi.Input<InTotoStatementResponse> intotoStatement,

  /// The actual provenance for the build.
  required final pulumi.Input<BuildProvenanceResponse> provenance,

  /// Serialized JSON representation of the provenance, used in generating the build signature in the corresponding build note. After verifying the signature, `provenance_bytes` can be unmarshalled and compared to the provenance to confirm that it is unchanged. A base64-encoded string representation of the provenance bytes is used for the signature in order to interoperate with openssl which expects this format for signature verification. The serialized form is captured both to avoid ambiguity in how the provenance is marshalled to json as well to prevent incompatibilities with future changes.
  required final pulumi.Input<String> provenanceBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inTotoSlsaProvenanceV1':
          pulumi.Input.mapInputValue<
            InTotoSlsaProvenanceV1Response,
            Map<String, dynamic>
          >(inTotoSlsaProvenanceV1, (value) => value.toMap()),
      'intotoProvenance':
          pulumi.Input.mapInputValue<
            InTotoProvenanceResponse,
            Map<String, dynamic>
          >(intotoProvenance, (value) => value.toMap()),
      'intotoStatement':
          pulumi.Input.mapInputValue<
            InTotoStatementResponse,
            Map<String, dynamic>
          >(intotoStatement, (value) => value.toMap()),
      'provenance':
          pulumi.Input.mapInputValue<
            BuildProvenanceResponse,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
      'provenanceBytes': provenanceBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inTotoSlsaProvenanceV1: pulumi.decodeObjectInput(
        map['inTotoSlsaProvenanceV1'],
        InTotoSlsaProvenanceV1Response.fromMap,
      ),
      intotoProvenance: pulumi.decodeObjectInput(
        map['intotoProvenance'],
        InTotoProvenanceResponse.fromMap,
      ),
      intotoStatement: pulumi.decodeObjectInput(
        map['intotoStatement'],
        InTotoStatementResponse.fromMap,
      ),
      provenance: pulumi.decodeObjectInput(
        map['provenance'],
        BuildProvenanceResponse.fromMap,
      ),
      provenanceBytes: pulumi.decodeInput(
        map['provenanceBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
