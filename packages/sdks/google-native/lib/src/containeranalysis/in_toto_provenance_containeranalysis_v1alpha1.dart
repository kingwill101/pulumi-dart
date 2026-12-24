// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'builder_config_containeranalysis_v1alpha1.dart';
import 'metadata_containeranalysis_v1alpha1.dart';
import 'recipe_containeranalysis_v1alpha1.dart';

class const InTotoProvenanceContaineranalysisV1alpha1({
  /// required
  final pulumi.Input<BuilderConfigContaineranalysisV1alpha1?>? builderConfig,

  /// The collection of artifacts that influenced the build including sources, dependencies, build tools, base images, and so on. This is considered to be incomplete unless metadata.completeness.materials is true. Unset or null is equivalent to empty.
  final pulumi.Input<List<String>?>? materials,
  final pulumi.Input<MetadataContaineranalysisV1alpha1?>? metadata,

  /// Identifies the configuration used for the build. When combined with materials, this SHOULD fully describe the build, such that re-running this recipe results in bit-for-bit identical output (if the build is reproducible). required
  final pulumi.Input<RecipeContaineranalysisV1alpha1?>? recipe,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BuilderConfigContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(builderConfig, (value) => value.toMap()),
      'materials': ?materials,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'recipe':
          ?pulumi.Input.mapOptionalInputValue<
            RecipeContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(recipe, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builderConfig: pulumi.decodeOptionalObjectInput(
        map['builderConfig'],
        BuilderConfigContaineranalysisV1alpha1.fromMap,
      ),
      materials: pulumi.decodeOptionalInput(
        map['materials'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        MetadataContaineranalysisV1alpha1.fromMap,
      ),
      recipe: pulumi.decodeOptionalObjectInput(
        map['recipe'],
        RecipeContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
