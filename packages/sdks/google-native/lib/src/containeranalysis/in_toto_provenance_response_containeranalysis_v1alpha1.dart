// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_response_containeranalysis_v1alpha1.dart';
import 'recipe_response_containeranalysis_v1alpha1.dart';

class const InTotoProvenanceResponseContaineranalysisV1alpha1({
  /// required
  required final pulumi.Input<Map<String, dynamic>> builderConfig,

  /// The collection of artifacts that influenced the build including sources, dependencies, build tools, base images, and so on. This is considered to be incomplete unless metadata.completeness.materials is true. Unset or null is equivalent to empty.
  required final pulumi.Input<List<String>> materials,
  required final pulumi.Input<MetadataResponseContaineranalysisV1alpha1>
  metadata,

  /// Identifies the configuration used for the build. When combined with materials, this SHOULD fully describe the build, such that re-running this recipe results in bit-for-bit identical output (if the build is reproducible). required
  required final pulumi.Input<RecipeResponseContaineranalysisV1alpha1> recipe,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderConfig': builderConfig,
      'materials': materials,
      'metadata':
          pulumi.Input.mapInputValue<
            MetadataResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'recipe':
          pulumi.Input.mapInputValue<
            RecipeResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(recipe, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builderConfig: pulumi.decodeInput(
        map['builderConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      materials: pulumi.decodeInput(
        map['materials'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        MetadataResponseContaineranalysisV1alpha1.fromMap,
      ),
      recipe: pulumi.decodeObjectInput(
        map['recipe'],
        RecipeResponseContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
