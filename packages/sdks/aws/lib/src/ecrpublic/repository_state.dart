// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_catalog_data.dart';

/// Input properties used for looking up and filtering Repository resources.
class const RepositoryState({
  /// Full ARN of the repository.
  final pulumi.Input<String?>? arn,

  /// Catalog data configuration for the repository. See below for schema.
  final pulumi.Input<RepositoryCatalogData?>? catalogData,
  final pulumi.Input<bool?>? forceDestroy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The registry ID where the repository was created.
  final pulumi.Input<String?>? registryId,

  /// Name of the repository.
  final pulumi.Input<String?>? repositoryName,

  /// The URI of the repository.
  final pulumi.Input<String?>? repositoryUri,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'catalogData':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryCatalogData,
            Map<String, dynamic>
          >(catalogData, (value) => value.toMap()),
      'forceDestroy': ?forceDestroy,
      'region': ?region,
      'registryId': ?registryId,
      'repositoryName': ?repositoryName,
      'repositoryUri': ?repositoryUri,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      catalogData: pulumi.decodeOptionalObjectInput(
        map['catalogData'],
        RepositoryCatalogData.fromMap,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
      repositoryName: pulumi.decodeOptionalInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      repositoryUri: pulumi.decodeOptionalInput(
        map['repositoryUri'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
