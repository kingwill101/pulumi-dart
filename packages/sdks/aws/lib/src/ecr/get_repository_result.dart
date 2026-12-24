// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_encryption_configuration.dart';
import 'get_repository_image_scanning_configuration.dart';
import 'get_repository_image_tag_mutability_exclusion_filter.dart';

/// Result data returned by getRepository.
class const GetRepositoryResult({
  /// Full ARN of the repository.
  final String? arn,

  /// Encryption configuration for the repository. See Encryption Configuration below.
  final List<GetRepositoryEncryptionConfiguration>? encryptionConfigurations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Configuration block that defines image scanning configuration for the repository. See Image Scanning Configuration below.
  final List<GetRepositoryImageScanningConfiguration>?
  imageScanningConfigurations,

  /// The tag mutability setting for the repository.
  final String? imageTagMutability,

  /// Block that defines filters to specify which image tags can override the default tag mutability setting.
  final List<GetRepositoryImageTagMutabilityExclusionFilter>?
  imageTagMutabilityExclusionFilters,

  /// List of image tags associated with the most recently pushed image in the repository.
  final List<String>? mostRecentImageTags,
  final String? name,
  final String? region,
  final String? registryId,

  /// URL of the repository (in the form `aws_account_id.dkr.ecr.region.amazonaws.com/repositoryName`).
  final String? repositoryUrl,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'encryptionConfigurations': ?switch (encryptionConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRepositoryEncryptionConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'imageScanningConfigurations': ?switch (imageScanningConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRepositoryImageScanningConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'imageTagMutability': ?imageTagMutability,
      'imageTagMutabilityExclusionFilters':
          ?switch (imageTagMutabilityExclusionFilters) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetRepositoryImageTagMutabilityExclusionFilter,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'mostRecentImageTags': ?mostRecentImageTags,
      'name': ?name,
      'region': ?region,
      'registryId': ?registryId,
      'repositoryUrl': ?repositoryUrl,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      encryptionConfigurations: pulumi.decodeOptional(
        map['encryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryEncryptionConfiguration.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageScanningConfigurations: pulumi.decodeOptional(
        map['imageScanningConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryImageScanningConfiguration.fromMap,
        ),
      ),
      imageTagMutability: pulumi.decodeOptional(
        map['imageTagMutability'],
        pulumi.decodeString,
      ),
      imageTagMutabilityExclusionFilters: pulumi.decodeOptional(
        map['imageTagMutabilityExclusionFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryImageTagMutabilityExclusionFilter.fromMap,
        ),
      ),
      mostRecentImageTags: pulumi.decodeOptional(
        map['mostRecentImageTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptional(map['registryId'], pulumi.decodeString),
      repositoryUrl: pulumi.decodeOptional(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
