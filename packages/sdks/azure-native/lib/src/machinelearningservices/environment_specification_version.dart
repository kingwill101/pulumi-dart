import 'package:pulumi/pulumi.dart' as pulumi;

import 'docker_build.dart';
import 'docker_image.dart';
import 'inference_container_properties.dart';

/// Environment specification version details.
/// &lt;see href="https://repo2docker.readthedocs.io/en/latest/specification.html" /&gt;
class const EnvironmentSpecificationVersion({
  /// Standard configuration file used by Conda that lets you install any kind of package, including Python, R, and C/C++ packages.
  /// &lt;see href="https://repo2docker.readthedocs.io/en/latest/config_files.html#environment-yml-install-a-conda-environment" /&gt;
  final pulumi.Input<String?>? condaFile,

  /// The asset description text.
  final pulumi.Input<String?>? description,

  /// Configuration settings for Docker.
  final pulumi.Input<dynamic>? docker,

  /// Defines configuration specific to inference.
  final pulumi.Input<InferenceContainerProperties?>?
  inferenceContainerProperties,

  /// If the name version are system generated (anonymous registration).
  final pulumi.Input<bool?>? isAnonymous,

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [docker].
  pulumi.Output<EnvironmentSpecificationVersionDockerUnion?>? get dockerValue =>
      switch (docker) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<EnvironmentSpecificationVersionDockerUnion?>(
            input,
            (value) => value == null
                ? null
                : EnvironmentSpecificationVersionDockerUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condaFile': ?condaFile,
      'description': ?description,
      'docker': ?docker,
      'inferenceContainerProperties':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceContainerProperties,
            Map<String, dynamic>
          >(inferenceContainerProperties, (value) => value.toMap()),
      'isAnonymous': ?isAnonymous,
      'properties': ?properties,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condaFile: pulumi.decodeOptionalInput(
        map['condaFile'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      docker: pulumi.decodeOptionalInput(map['docker'], (value) => value),
      inferenceContainerProperties: pulumi.decodeOptionalObjectInput(
        map['inferenceContainerProperties'],
        InferenceContainerProperties.fromMap,
      ),
      isAnonymous: pulumi.decodeOptionalInput(
        map['isAnonymous'],
        pulumi.decodeBool,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'dockerSpecificationType' wire property.
sealed class EnvironmentSpecificationVersionDockerUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    EnvironmentSpecificationVersionDockerUnion item => item,
    DockerBuild item => EnvironmentSpecificationVersionDockerUnionAsDockerBuild(
      item,
    ),
    DockerImage item => EnvironmentSpecificationVersionDockerUnionAsDockerImage(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      EnvironmentSpecificationVersionDockerUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid EnvironmentSpecificationVersionDockerUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['dockerSpecificationType']) {
        'Build' => EnvironmentSpecificationVersionDockerUnionAsDockerBuild(
          DockerBuild.fromMap(map),
        ),
        'Image' => EnvironmentSpecificationVersionDockerUnionAsDockerImage(
          DockerImage.fromMap(map),
        ),
        _ => throw FormatException(
          'Unknown EnvironmentSpecificationVersionDockerUnion discriminator',
        ),
      };
}

final class const EnvironmentSpecificationVersionDockerUnionAsDockerBuild(
  final DockerBuild value,
) extends EnvironmentSpecificationVersionDockerUnion {
  @override
  Map<String, dynamic> toMap() => {
    'dockerSpecificationType': 'Build',
    ...value.toMap(),
  };
}

final class const EnvironmentSpecificationVersionDockerUnionAsDockerImage(
  final DockerImage value,
) extends EnvironmentSpecificationVersionDockerUnion {
  @override
  Map<String, dynamic> toMap() => {
    'dockerSpecificationType': 'Image',
    ...value.toMap(),
  };
}
