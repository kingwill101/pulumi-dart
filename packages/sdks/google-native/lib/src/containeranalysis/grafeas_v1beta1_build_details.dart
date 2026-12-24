// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_provenance_containeranalysis_v1beta1.dart';
import 'in_toto_slsa_provenance_v1_containeranalysis_v1beta1.dart';

/// Details of a build occurrence.
class const GrafeasV1beta1BuildDetails({
  final pulumi.Input<InTotoSlsaProvenanceV1ContaineranalysisV1beta1?>?
  inTotoSlsaProvenanceV1,

  /// The actual provenance for the build.
  required final pulumi.Input<BuildProvenanceContaineranalysisV1beta1>
  provenance,

  /// Serialized JSON representation of the provenance, used in generating the build signature in the corresponding build note. After verifying the signature, `provenance_bytes` can be unmarshalled and compared to the provenance to confirm that it is unchanged. A base64-encoded string representation of the provenance bytes is used for the signature in order to interoperate with openssl which expects this format for signature verification. The serialized form is captured both to avoid ambiguity in how the provenance is marshalled to json as well to prevent incompatibilities with future changes.
  final pulumi.Input<String?>? provenanceBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inTotoSlsaProvenanceV1':
          ?pulumi.Input.mapOptionalInputValue<
            InTotoSlsaProvenanceV1ContaineranalysisV1beta1,
            Map<String, dynamic>
          >(inTotoSlsaProvenanceV1, (value) => value.toMap()),
      'provenance':
          pulumi.Input.mapInputValue<
            BuildProvenanceContaineranalysisV1beta1,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
      'provenanceBytes': ?provenanceBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inTotoSlsaProvenanceV1: pulumi.decodeOptionalObjectInput(
        map['inTotoSlsaProvenanceV1'],
        InTotoSlsaProvenanceV1ContaineranalysisV1beta1.fromMap,
      ),
      provenance: pulumi.decodeObjectInput(
        map['provenance'],
        BuildProvenanceContaineranalysisV1beta1.fromMap,
      ),
      provenanceBytes: pulumi.decodeOptionalInput(
        map['provenanceBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
