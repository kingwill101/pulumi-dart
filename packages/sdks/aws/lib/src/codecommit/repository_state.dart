// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Repository resources.
class const RepositoryState({
  /// The ARN of the repository
  final pulumi.Input<String?>? arn,

  /// The URL to use for cloning the repository over HTTPS.
  final pulumi.Input<String?>? cloneUrlHttp,

  /// The URL to use for cloning the repository over SSH.
  final pulumi.Input<String?>? cloneUrlSsh,

  /// The default branch of the repository. The branch specified here needs to exist.
  final pulumi.Input<String?>? defaultBranch,

  /// The description of the repository. This needs to be less than 1000 characters
  final pulumi.Input<String?>? description,

  /// The ARN of the encryption key. If no key is specified, the default `aws/codecommit` Amazon Web Services managed key is used.
  final pulumi.Input<String?>? kmsKeyId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the repository
  final pulumi.Input<String?>? repositoryId,

  /// The name for the repository. This needs to be less than 100 characters.
  final pulumi.Input<String?>? repositoryName,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cloneUrlHttp': ?cloneUrlHttp,
      'cloneUrlSsh': ?cloneUrlSsh,
      'defaultBranch': ?defaultBranch,
      'description': ?description,
      'kmsKeyId': ?kmsKeyId,
      'region': ?region,
      'repositoryId': ?repositoryId,
      'repositoryName': ?repositoryName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cloneUrlHttp: pulumi.decodeOptionalInput(
        map['cloneUrlHttp'],
        pulumi.decodeString,
      ),
      cloneUrlSsh: pulumi.decodeOptionalInput(
        map['cloneUrlSsh'],
        pulumi.decodeString,
      ),
      defaultBranch: pulumi.decodeOptionalInput(
        map['defaultBranch'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptionalInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      repositoryName: pulumi.decodeOptionalInput(
        map['repositoryName'],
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
