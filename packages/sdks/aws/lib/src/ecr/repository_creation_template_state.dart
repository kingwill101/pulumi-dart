// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_creation_template_encryption_configuration.dart';
import 'repository_creation_template_image_tag_mutability_exclusion_filter.dart';

/// Input properties used for looking up and filtering RepositoryCreationTemplate resources.
class const RepositoryCreationTemplateState({
  /// Which features this template applies to. Must contain one or more of `CREATE_ON_PUSH`, `PULL_THROUGH_CACHE`, or `REPLICATION`.
  final pulumi.Input<List<String>?>? appliedFors,

  /// A custom IAM role to use for repository creation. Required if using repository tags or KMS encryption.
  final pulumi.Input<String?>? customRoleArn,

  /// The description for this template.
  final pulumi.Input<String?>? description,

  /// Encryption configuration for any created repositories. See below for schema.
  final pulumi.Input<List<RepositoryCreationTemplateEncryptionConfiguration>?>?
  encryptionConfigurations,

  /// The tag mutability setting for any created repositories. Must be one of: `MUTABLE`, `IMMUTABLE`, `IMMUTABLE_WITH_EXCLUSION`, or `MUTABLE_WITH_EXCLUSION`. Defaults to `MUTABLE`.
  final pulumi.Input<String?>? imageTagMutability,

  /// Configuration block that defines filters to specify which image tags can override the default tag mutability setting. Only applicable when `imageTagMutability` is set to `IMMUTABLE_WITH_EXCLUSION` or `MUTABLE_WITH_EXCLUSION`. See below for schema.
  final pulumi.Input<
    List<RepositoryCreationTemplateImageTagMutabilityExclusionFilter>?
  >?
  imageTagMutabilityExclusionFilters,

  /// The lifecycle policy document to apply to any created repositories. See more details about [Policy Parameters](http://docs.aws.amazon.com/AmazonECR/latest/userguide/LifecyclePolicies.html#lifecycle_policy_parameters) in the official AWS docs. Consider using the `aws.ecr.getLifecyclePolicyDocument` dataSource to generate/manage the JSON document used for the `lifecyclePolicy` argument.
  final pulumi.Input<String?>? lifecyclePolicy,

  /// The repository name prefix to match against. Use `ROOT` to match any prefix that doesn't explicitly match another template.
  final pulumi.Input<String?>? prefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The registry ID the repository creation template applies to.
  final pulumi.Input<String?>? registryId,

  /// The registry policy document to apply to any created repositories. This is a JSON formatted string. For more information about building IAM policy documents with Terraform, see the AWS IAM Policy Document Guide.
  final pulumi.Input<String?>? repositoryPolicy,

  /// A map of tags to assign to any created repositories.
  final pulumi.Input<Map<String, String>?>? resourceTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliedFors': ?appliedFors,
      'customRoleArn': ?customRoleArn,
      'description': ?description,
      'encryptionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<RepositoryCreationTemplateEncryptionConfiguration>,
            List<Map<String, dynamic>>
          >(
            encryptionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  RepositoryCreationTemplateEncryptionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'imageTagMutability': ?imageTagMutability,
      'imageTagMutabilityExclusionFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RepositoryCreationTemplateImageTagMutabilityExclusionFilter>,
            List<Map<String, dynamic>>
          >(
            imageTagMutabilityExclusionFilters,
            (value) =>
                pulumi.Input.encodeList<
                  RepositoryCreationTemplateImageTagMutabilityExclusionFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      appliedFors: pulumi.decodeOptionalInput(
        map['appliedFors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customRoleArn: pulumi.decodeOptionalInput(
        map['customRoleArn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfigurations: pulumi.decodeOptionalInput(
        map['encryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          RepositoryCreationTemplateEncryptionConfiguration.fromMap,
        ),
      ),
      imageTagMutability: pulumi.decodeOptionalInput(
        map['imageTagMutability'],
        pulumi.decodeString,
      ),
      imageTagMutabilityExclusionFilters: pulumi.decodeOptionalInput(
        map['imageTagMutabilityExclusionFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          RepositoryCreationTemplateImageTagMutabilityExclusionFilter.fromMap,
        ),
      ),
      lifecyclePolicy: pulumi.decodeOptionalInput(
        map['lifecyclePolicy'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
      repositoryPolicy: pulumi.decodeOptionalInput(
        map['repositoryPolicy'],
        pulumi.decodeString,
      ),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
