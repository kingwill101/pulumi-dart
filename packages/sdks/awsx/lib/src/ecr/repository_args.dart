// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy.dart';

import 'package:pulumi_aws/ecr.dart' as pulumi_aws_ecr;

/// {@template pulumi_ecr_repository_args_doc}
/// The set of arguments for Repository.
/// {@endtemplate}
/// {@macro pulumi_ecr_repository_args_doc}
class const RepositoryArgs({
  /// Encryption configuration for the repository. See below for schema.
  final pulumi.Input<List<pulumi_aws_ecr.RepositoryEncryptionConfiguration>?>?
  encryptionConfigurations,

  /// If `true`, will delete the repository even if it contains images.
  /// Defaults to `false`.
  final pulumi.Input<bool?>? forceDelete,

  /// Configuration block that defines image scanning configuration for the repository. By default, image scanning must be manually triggered. See the [ECR User Guide](https://docs.aws.amazon.com/AmazonECR/latest/userguide/image-scanning.html) for more information about image scanning.
  final pulumi.Input<pulumi_aws_ecr.RepositoryImageScanningConfiguration?>?
  imageScanningConfiguration,

  /// The tag mutability setting for the repository. Must be one of: `MUTABLE`, `IMMUTABLE`, `IMMUTABLE_WITH_EXCLUSION`, or `MUTABLE_WITH_EXCLUSION`. Defaults to `MUTABLE`.
  final pulumi.Input<String?>? imageTagMutability,

  /// Configuration block that defines filters to specify which image tags can override the default tag mutability setting. Only applicable when `imageTagMutability` is set to `IMMUTABLE_WITH_EXCLUSION` or `MUTABLE_WITH_EXCLUSION`. See below for schema.
  final pulumi.Input<
    List<pulumi_aws_ecr.RepositoryImageTagMutabilityExclusionFilter>?
  >?
  imageTagMutabilityExclusionFilters,

  /// A lifecycle policy consists of one or more rules that determine which images in a repository should be expired. If not provided, this will default to untagged images expiring after 1 day.
  final pulumi.Input<LifecyclePolicy?>? lifecyclePolicy,

  /// Name of the repository.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_ecr.RepositoryEncryptionConfiguration>,
            List<Map<String, dynamic>>
          >(
            encryptionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_ecr.RepositoryEncryptionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'forceDelete': ?forceDelete,
      'imageScanningConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            pulumi_aws_ecr.RepositoryImageScanningConfiguration,
            Map<String, dynamic>
          >(imageScanningConfiguration, (value) => value.toMap()),
      'imageTagMutability': ?imageTagMutability,
      'imageTagMutabilityExclusionFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_ecr.RepositoryImageTagMutabilityExclusionFilter>,
            List<Map<String, dynamic>>
          >(
            imageTagMutabilityExclusionFilters,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_ecr.RepositoryImageTagMutabilityExclusionFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lifecyclePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicy,
            Map<String, dynamic>
          >(lifecyclePolicy, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionConfigurations: pulumi.decodeOptionalInput(
        map['encryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          pulumi_aws_ecr.RepositoryEncryptionConfiguration.fromMap,
        ),
      ),
      forceDelete: pulumi.decodeOptionalInput(
        map['forceDelete'],
        pulumi.decodeBool,
      ),
      imageScanningConfiguration: pulumi.decodeOptionalObjectInput(
        map['imageScanningConfiguration'],
        pulumi_aws_ecr.RepositoryImageScanningConfiguration.fromMap,
      ),
      imageTagMutability: pulumi.decodeOptionalInput(
        map['imageTagMutability'],
        pulumi.decodeString,
      ),
      imageTagMutabilityExclusionFilters: pulumi.decodeOptionalInput(
        map['imageTagMutabilityExclusionFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          pulumi_aws_ecr.RepositoryImageTagMutabilityExclusionFilter.fromMap,
        ),
      ),
      lifecyclePolicy: pulumi.decodeOptionalObjectInput(
        map['lifecyclePolicy'],
        LifecyclePolicy.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
