// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grafeas_v1_slsa_provenance_zero_two_slsa_invocation_response.dart';
import 'grafeas_v1_slsa_provenance_zero_two_slsa_material_response.dart';
import 'grafeas_v1_slsa_provenance_zero_two_slsa_metadata_response.dart';

/// See full explanation of fields at slsa.dev/provenance/v0.2.
class const SlsaProvenanceZeroTwoResponse({
  required final pulumi.Input<Map<String, String>> buildConfig,
  required final pulumi.Input<String> buildType,
  required final pulumi.Input<Map<String, dynamic>> builder,
  required final pulumi.Input<
    GrafeasV1SlsaProvenanceZeroTwoSlsaInvocationResponse
  >
  invocation,
  required final pulumi.Input<
    List<GrafeasV1SlsaProvenanceZeroTwoSlsaMaterialResponse>
  >
  materials,
  required final pulumi.Input<
    GrafeasV1SlsaProvenanceZeroTwoSlsaMetadataResponse
  >
  metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildConfig': buildConfig,
      'buildType': buildType,
      'builder': builder,
      'invocation':
          pulumi.Input.mapInputValue<
            GrafeasV1SlsaProvenanceZeroTwoSlsaInvocationResponse,
            Map<String, dynamic>
          >(invocation, (value) => value.toMap()),
      'materials':
          pulumi.Input.mapInputValue<
            List<GrafeasV1SlsaProvenanceZeroTwoSlsaMaterialResponse>,
            List<Map<String, dynamic>>
          >(
            materials,
            (value) =>
                pulumi.Input.encodeList<
                  GrafeasV1SlsaProvenanceZeroTwoSlsaMaterialResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata':
          pulumi.Input.mapInputValue<
            GrafeasV1SlsaProvenanceZeroTwoSlsaMetadataResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildConfig: pulumi.decodeInput(
        map['buildConfig'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      buildType: pulumi.decodeInput(map['buildType'], pulumi.decodeString),
      builder: pulumi.decodeInput(
        map['builder'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      invocation: pulumi.decodeObjectInput(
        map['invocation'],
        GrafeasV1SlsaProvenanceZeroTwoSlsaInvocationResponse.fromMap,
      ),
      materials: pulumi.decodeInput(
        map['materials'],
        (value) => pulumi.decodeObjectList(
          value,
          GrafeasV1SlsaProvenanceZeroTwoSlsaMaterialResponse.fromMap,
        ),
      ),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        GrafeasV1SlsaProvenanceZeroTwoSlsaMetadataResponse.fromMap,
      ),
    );
  }
}
