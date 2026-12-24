// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grafeas_v1_slsa_provenance_zero_two_slsa_builder.dart';
import 'grafeas_v1_slsa_provenance_zero_two_slsa_invocation.dart';
import 'grafeas_v1_slsa_provenance_zero_two_slsa_material.dart';
import 'grafeas_v1_slsa_provenance_zero_two_slsa_metadata.dart';

/// See full explanation of fields at slsa.dev/provenance/v0.2.
class const SlsaProvenanceZeroTwo({
  final pulumi.Input<Map<String, String>?>? buildConfig,
  final pulumi.Input<String?>? buildType,
  final pulumi.Input<GrafeasV1SlsaProvenanceZeroTwoSlsaBuilder?>? builder,
  final pulumi.Input<GrafeasV1SlsaProvenanceZeroTwoSlsaInvocation?>? invocation,
  final pulumi.Input<List<GrafeasV1SlsaProvenanceZeroTwoSlsaMaterial>?>?
  materials,
  final pulumi.Input<GrafeasV1SlsaProvenanceZeroTwoSlsaMetadata?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildConfig': ?buildConfig,
      'buildType': ?buildType,
      'builder':
          ?pulumi.Input.mapOptionalInputValue<
            GrafeasV1SlsaProvenanceZeroTwoSlsaBuilder,
            Map<String, dynamic>
          >(builder, (value) => value.toMap()),
      'invocation':
          ?pulumi.Input.mapOptionalInputValue<
            GrafeasV1SlsaProvenanceZeroTwoSlsaInvocation,
            Map<String, dynamic>
          >(invocation, (value) => value.toMap()),
      'materials':
          ?pulumi.Input.mapOptionalInputValue<
            List<GrafeasV1SlsaProvenanceZeroTwoSlsaMaterial>,
            List<Map<String, dynamic>>
          >(
            materials,
            (value) =>
                pulumi.Input.encodeList<
                  GrafeasV1SlsaProvenanceZeroTwoSlsaMaterial,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            GrafeasV1SlsaProvenanceZeroTwoSlsaMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildConfig: pulumi.decodeOptionalInput(
        map['buildConfig'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      buildType: pulumi.decodeOptionalInput(
        map['buildType'],
        pulumi.decodeString,
      ),
      builder: pulumi.decodeOptionalObjectInput(
        map['builder'],
        GrafeasV1SlsaProvenanceZeroTwoSlsaBuilder.fromMap,
      ),
      invocation: pulumi.decodeOptionalObjectInput(
        map['invocation'],
        GrafeasV1SlsaProvenanceZeroTwoSlsaInvocation.fromMap,
      ),
      materials: pulumi.decodeOptionalInput(
        map['materials'],
        (value) => pulumi.decodeObjectList(
          value,
          GrafeasV1SlsaProvenanceZeroTwoSlsaMaterial.fromMap,
        ),
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        GrafeasV1SlsaProvenanceZeroTwoSlsaMetadata.fromMap,
      ),
    );
  }
}
