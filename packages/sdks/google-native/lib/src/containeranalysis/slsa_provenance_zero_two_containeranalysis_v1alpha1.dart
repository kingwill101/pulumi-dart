// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_containeranalysis_v1alpha1_slsa_provenance_zero_two_slsa_builder.dart';
import 'google_devtools_containeranalysis_v1alpha1_slsa_provenance_zero_two_slsa_invocation.dart';
import 'google_devtools_containeranalysis_v1alpha1_slsa_provenance_zero_two_slsa_material.dart';
import 'google_devtools_containeranalysis_v1alpha1_slsa_provenance_zero_two_slsa_metadata.dart';

/// SlsaProvenanceZeroTwo is the slsa provenance as defined by the slsa spec. See full explanation of fields at slsa.dev/provenance/v0.2.
class const SlsaProvenanceZeroTwoContaineranalysisV1alpha1({
  /// Lists the steps in the build.
  final pulumi.Input<Map<String, String>?>? buildConfig,

  /// URI indicating what type of build was performed.
  final pulumi.Input<String?>? buildType,

  /// Identifies the entity that executed the recipe, which is trusted to have correctly performed the operation and populated this provenance.
  final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaBuilder?
  >?
  builder,

  /// Identifies the event that kicked off the build.
  final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaInvocation?
  >?
  invocation,

  /// The collection of artifacts that influenced the build including sources, dependencies, build tools, base images, and so on.
  final pulumi.Input<
    List<
      GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMaterial
    >?
  >?
  materials,

  /// Other properties of the build.
  final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMetadata?
  >?
  metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildConfig': ?buildConfig,
      'buildType': ?buildType,
      'builder':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaBuilder,
            Map<String, dynamic>
          >(builder, (value) => value.toMap()),
      'invocation':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaInvocation,
            Map<String, dynamic>
          >(invocation, (value) => value.toMap()),
      'materials':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMaterial
            >,
            List<Map<String, dynamic>>
          >(
            materials,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMaterial,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMetadata,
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
        GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaBuilder
            .fromMap,
      ),
      invocation: pulumi.decodeOptionalObjectInput(
        map['invocation'],
        GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaInvocation
            .fromMap,
      ),
      materials: pulumi.decodeOptionalInput(
        map['materials'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMaterial
              .fromMap,
        ),
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMetadata
            .fromMap,
      ),
    );
  }
}
