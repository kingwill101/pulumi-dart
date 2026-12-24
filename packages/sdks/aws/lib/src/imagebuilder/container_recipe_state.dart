// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_recipe_component.dart';
import 'container_recipe_instance_configuration.dart';
import 'container_recipe_target_repository.dart';

/// Input properties used for looking up and filtering ContainerRecipe resources.
class const ContainerRecipeState({
  /// (Required) ARN of the container recipe.
  final pulumi.Input<String?>? arn,

  /// Ordered configuration block(s) with components for the container recipe. Detailed below.
  final pulumi.Input<List<ContainerRecipeComponent>?>? components,

  /// The type of the container to create. Valid values: `DOCKER`.
  final pulumi.Input<String?>? containerType,

  /// Date the container recipe was created.
  final pulumi.Input<String?>? dateCreated,

  /// The description of the container recipe.
  final pulumi.Input<String?>? description,

  /// The Dockerfile template used to build the image as an inline data blob.
  final pulumi.Input<String?>? dockerfileTemplateData,

  /// The Amazon S3 URI for the Dockerfile that will be used to build the container image.
  final pulumi.Input<String?>? dockerfileTemplateUri,

  /// A flag that indicates if the target container is encrypted.
  final pulumi.Input<bool?>? encrypted,

  /// Configuration block used to configure an instance for building and testing container images. Detailed below.
  final pulumi.Input<ContainerRecipeInstanceConfiguration?>?
  instanceConfiguration,

  /// The KMS key used to encrypt the container image.
  final pulumi.Input<String?>? kmsKeyId,

  /// The name of the container recipe.
  final pulumi.Input<String?>? name,

  /// Owner of the container recipe.
  final pulumi.Input<String?>? owner,

  /// The base image for the container recipe.
  final pulumi.Input<String?>? parentImage,

  /// Platform of the container recipe.
  final pulumi.Input<String?>? platform,

  /// Specifies the operating system platform when you use a custom base image.
  final pulumi.Input<String?>? platformOverride,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags for the container recipe. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The destination repository for the container image. Detailed below.
  final pulumi.Input<ContainerRecipeTargetRepository?>? targetRepository,

  /// Version of the container recipe.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? version,

  /// The working directory to be used during build and test workflows.
  final pulumi.Input<String?>? workingDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'components':
          ?pulumi.Input.mapOptionalInputValue<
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
      'containerType': ?containerType,
      'dateCreated': ?dateCreated,
      'description': ?description,
      'dockerfileTemplateData': ?dockerfileTemplateData,
      'dockerfileTemplateUri': ?dockerfileTemplateUri,
      'encrypted': ?encrypted,
      'instanceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerRecipeInstanceConfiguration,
            Map<String, dynamic>
          >(instanceConfiguration, (value) => value.toMap()),
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'owner': ?owner,
      'parentImage': ?parentImage,
      'platform': ?platform,
      'platformOverride': ?platformOverride,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetRepository':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerRecipeTargetRepository,
            Map<String, dynamic>
          >(targetRepository, (value) => value.toMap()),
      'version': ?version,
      'workingDirectory': ?workingDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      components: pulumi.decodeOptionalInput(
        map['components'],
        (value) =>
            pulumi.decodeObjectList(value, ContainerRecipeComponent.fromMap),
      ),
      containerType: pulumi.decodeOptionalInput(
        map['containerType'],
        pulumi.decodeString,
      ),
      dateCreated: pulumi.decodeOptionalInput(
        map['dateCreated'],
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
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeBool,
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
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      parentImage: pulumi.decodeOptionalInput(
        map['parentImage'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      platformOverride: pulumi.decodeOptionalInput(
        map['platformOverride'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetRepository: pulumi.decodeOptionalObjectInput(
        map['targetRepository'],
        ContainerRecipeTargetRepository.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      workingDirectory: pulumi.decodeOptionalInput(
        map['workingDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
