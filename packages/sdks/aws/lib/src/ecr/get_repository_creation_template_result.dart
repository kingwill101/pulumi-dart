// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_creation_template_encryption_configuration.dart';
import 'get_repository_creation_template_image_tag_mutability_exclusion_filter.dart';

/// Result data returned by getRepositoryCreationTemplate.
class const GetRepositoryCreationTemplateResult({
  /// Which features this template applies to. Contains one or more of `CREATE_ON_PUSH`, `PULL_THROUGH_CACHE`, or `REPLICATION`.
  final List<String>? appliedFors,

  /// The ARN of the custom role used for repository creation.
  final String? customRoleArn,

  /// The description for this template.
  final String? description,

  /// Encryption configuration for any created repositories. See Encryption Configuration below.
  final List<GetRepositoryCreationTemplateEncryptionConfiguration>?
  encryptionConfigurations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The tag mutability setting for any created repositories.
  final String? imageTagMutability,

  /// Block that defines filters to specify which image tags can override the default tag mutability setting.
  final List<GetRepositoryCreationTemplateImageTagMutabilityExclusionFilter>?
  imageTagMutabilityExclusionFilters,

  /// The lifecycle policy document to apply to any created repositories.
  final String? lifecyclePolicy,
  final String? prefix,
  final String? region,

  /// The registry ID the repository creation template applies to.
  final String? registryId,

  /// The registry policy document to apply to any created repositories.
  final String? repositoryPolicy,

  /// A map of tags to assign to any created repositories.
  final Map<String, String>? resourceTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliedFors': ?appliedFors,
      'customRoleArn': ?customRoleArn,
      'description': ?description,
      'encryptionConfigurations': ?switch (encryptionConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRepositoryCreationTemplateEncryptionConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'imageTagMutability': ?imageTagMutability,
      'imageTagMutabilityExclusionFilters':
          ?switch (imageTagMutabilityExclusionFilters) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetRepositoryCreationTemplateImageTagMutabilityExclusionFilter,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'lifecyclePolicy': ?lifecyclePolicy,
      'prefix': ?prefix,
      'region': ?region,
      'registryId': ?registryId,
      'repositoryPolicy': ?repositoryPolicy,
      'resourceTags': ?resourceTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliedFors: pulumi.decodeOptional(
        map['appliedFors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customRoleArn: pulumi.decodeOptional(
        map['customRoleArn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfigurations: pulumi.decodeOptional(
        map['encryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryCreationTemplateEncryptionConfiguration.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageTagMutability: pulumi.decodeOptional(
        map['imageTagMutability'],
        pulumi.decodeString,
      ),
      imageTagMutabilityExclusionFilters: pulumi.decodeOptional(
        map['imageTagMutabilityExclusionFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryCreationTemplateImageTagMutabilityExclusionFilter
              .fromMap,
        ),
      ),
      lifecyclePolicy: pulumi.decodeOptional(
        map['lifecyclePolicy'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptional(map['registryId'], pulumi.decodeString),
      repositoryPolicy: pulumi.decodeOptional(
        map['repositoryPolicy'],
        pulumi.decodeString,
      ),
      resourceTags: pulumi.decodeOptional(
        map['resourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
