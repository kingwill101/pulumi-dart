// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_recipe_component.dart';
import 'container_recipe_instance_configuration.dart';
import 'container_recipe_target_repository.dart';

/// {@template pulumi_imagebuilder_container_recipe_container_recipe_args_doc}
/// The set of arguments for ContainerRecipe.
/// {@endtemplate}
/// {@macro pulumi_imagebuilder_container_recipe_container_recipe_args_doc}
class const ContainerRecipeArgs({
  /// Ordered configuration block(s) with components for the container recipe. Detailed below.
  required final pulumi.Input<List<ContainerRecipeComponent>> components,

  /// The type of the container to create. Valid values: `DOCKER`.
  required final pulumi.Input<String> containerType,

  /// The description of the container recipe.
  final pulumi.Input<String?>? description,

  /// The Dockerfile template used to build the image as an inline data blob.
  final pulumi.Input<String?>? dockerfileTemplateData,

  /// The Amazon S3 URI for the Dockerfile that will be used to build the container image.
  final pulumi.Input<String?>? dockerfileTemplateUri,

  /// Configuration block used to configure an instance for building and testing container images. Detailed below.
  final pulumi.Input<ContainerRecipeInstanceConfiguration?>?
  instanceConfiguration,

  /// The KMS key used to encrypt the container image.
  final pulumi.Input<String?>? kmsKeyId,

  /// The name of the container recipe.
  final pulumi.Input<String?>? name,

  /// The base image for the container recipe.
  required final pulumi.Input<String> parentImage,

  /// Specifies the operating system platform when you use a custom base image.
  final pulumi.Input<String?>? platformOverride,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags for the container recipe. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The destination repository for the container image. Detailed below.
  required final pulumi.Input<ContainerRecipeTargetRepository> targetRepository,

  /// Version of the container recipe.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> version,

  /// The working directory to be used during build and test workflows.
  final pulumi.Input<String?>? workingDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'components':
          pulumi.Input.mapInputValue<
            List<ContainerRecipeComponent>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerRecipeComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containerType': containerType,
      'description': ?description,
      'dockerfileTemplateData': ?dockerfileTemplateData,
      'dockerfileTemplateUri': ?dockerfileTemplateUri,
      'instanceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerRecipeInstanceConfiguration,
            Map<String, dynamic>
          >(instanceConfiguration, (value) => value.toMap()),
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'parentImage': parentImage,
      'platformOverride': ?platformOverride,
      'region': ?region,
      'tags': ?tags,
      'targetRepository':
          pulumi.Input.mapInputValue<
            ContainerRecipeTargetRepository,
            Map<String, dynamic>
          >(targetRepository, (value) => value.toMap()),
      'version': version,
      'workingDirectory': ?workingDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      components: pulumi.decodeInput(
        map['components'],
        (value) =>
            pulumi.decodeObjectList(value, ContainerRecipeComponent.fromMap),
      ),
      containerType: pulumi.decodeInput(
        map['containerType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dockerfileTemplateData: pulumi.decodeOptionalInput(
        map['dockerfileTemplateData'],
        pulumi.decodeString,
      ),
      dockerfileTemplateUri: pulumi.decodeOptionalInput(
        map['dockerfileTemplateUri'],
        pulumi.decodeString,
      ),
      instanceConfiguration: pulumi.decodeOptionalObjectInput(
        map['instanceConfiguration'],
        ContainerRecipeInstanceConfiguration.fromMap,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentImage: pulumi.decodeInput(map['parentImage'], pulumi.decodeString),
      platformOverride: pulumi.decodeOptionalInput(
        map['platformOverride'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetRepository: pulumi.decodeObjectInput(
        map['targetRepository'],
        ContainerRecipeTargetRepository.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
      workingDirectory: pulumi.decodeOptionalInput(
        map['workingDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
