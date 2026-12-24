// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_containeranalysis_v1alpha1_slsa_provenance_zero_two_slsa_invocation_response.dart';
import 'google_devtools_containeranalysis_v1alpha1_slsa_provenance_zero_two_slsa_material_response.dart';
import 'google_devtools_containeranalysis_v1alpha1_slsa_provenance_zero_two_slsa_metadata_response.dart';

/// SlsaProvenanceZeroTwo is the slsa provenance as defined by the slsa spec. See full explanation of fields at slsa.dev/provenance/v0.2.
class const SlsaProvenanceZeroTwoResponseContaineranalysisV1alpha1({
  /// Lists the steps in the build.
  required final pulumi.Input<Map<String, String>> buildConfig,

  /// URI indicating what type of build was performed.
  required final pulumi.Input<String> buildType,

  /// Identifies the entity that executed the recipe, which is trusted to have correctly performed the operation and populated this provenance.
  required final pulumi.Input<Map<String, dynamic>> builder,

  /// Identifies the event that kicked off the build.
  required final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaInvocationResponse
  >
  invocation,

  /// The collection of artifacts that influenced the build including sources, dependencies, build tools, base images, and so on.
  required final pulumi.Input<
    List<
      GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMaterialResponse
    >
  >
  materials,

  /// Other properties of the build.
  required final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMetadataResponse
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
            GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaInvocationResponse,
            Map<String, dynamic>
          >(invocation, (value) => value.toMap()),
      'materials':
          pulumi.Input.mapInputValue<
            List<
              GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMaterialResponse
            >,
            List<Map<String, dynamic>>
          >(
            materials,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMaterialResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata':
          pulumi.Input.mapInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMetadataResponse,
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
        GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaInvocationResponse
            .fromMap,
      ),
      materials: pulumi.decodeInput(
        map['materials'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMaterialResponse
              .fromMap,
        ),
      ),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMetadataResponse
            .fromMap,
      ),
    );
  }
}
