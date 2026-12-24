// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_container_recipe_component.dart';
import 'get_container_recipe_instance_configuration.dart';
import 'get_container_recipe_target_repository.dart';

/// Result data returned by getContainerRecipe.
class const GetContainerRecipeResult({
  final String? arn,

  /// List of objects with components for the container recipe.
  final List<GetContainerRecipeComponent>? components,

  /// Type of the container.
  final String? containerType,

  /// Date the container recipe was created.
  final String? dateCreated,

  /// Description of the container recipe.
  final String? description,

  /// Dockerfile template used to build the image.
  final String? dockerfileTemplateData,

  /// Whether to encrypt the volume. Defaults to unset, which is the value inherited from the parent image.
  final bool? encrypted,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of objects with instance configurations for building and testing container images.
  final List<GetContainerRecipeInstanceConfiguration>? instanceConfigurations,

  /// KMS key used to encrypt the container image.
  final String? kmsKeyId,

  /// Name of the container recipe.
  final String? name,

  /// Owner of the container recipe.
  final String? owner,

  /// Base image for the container recipe.
  final String? parentImage,

  /// Platform of the container recipe.
  final String? platform,
  final String? region,

  /// Key-value map of resource tags for the container recipe.
  final Map<String, String>? tags,

  /// Destination repository for the container image.
  final List<GetContainerRecipeTargetRepository>? targetRepositories,

  /// Version of the container recipe.
  final String? version,

  /// Working directory used during build and test workflows.
  final String? workingDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'components': ?switch (components) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetContainerRecipeComponent,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'containerType': ?containerType,
      'dateCreated': ?dateCreated,
      'description': ?description,
      'dockerfileTemplateData': ?dockerfileTemplateData,
      'encrypted': ?encrypted,
      'id': ?id,
      'instanceConfigurations': ?switch (instanceConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetContainerRecipeInstanceConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'owner': ?owner,
      'parentImage': ?parentImage,
      'platform': ?platform,
      'region': ?region,
      'tags': ?tags,
      'targetRepositories': ?switch (targetRepositories) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetContainerRecipeTargetRepository,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'version': ?version,
      'workingDirectory': ?workingDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      components: pulumi.decodeOptional(
        map['components'],
        (value) =>
            pulumi.decodeObjectList(value, GetContainerRecipeComponent.fromMap),
      ),
      containerType: pulumi.decodeOptional(
        map['containerType'],
        pulumi.decodeString,
      ),
      dateCreated: pulumi.decodeOptional(
        map['dateCreated'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dockerfileTemplateData: pulumi.decodeOptional(
        map['dockerfileTemplateData'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeOptional(map['encrypted'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceConfigurations: pulumi.decodeOptional(
        map['instanceConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContainerRecipeInstanceConfiguration.fromMap,
        ),
      ),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      parentImage: pulumi.decodeOptional(
        map['parentImage'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeOptional(map['platform'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetRepositories: pulumi.decodeOptional(
        map['targetRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContainerRecipeTargetRepository.fromMap,
        ),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      workingDirectory: pulumi.decodeOptional(
        map['workingDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
