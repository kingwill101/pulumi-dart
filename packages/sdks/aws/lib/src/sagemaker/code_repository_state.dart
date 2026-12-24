// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'code_repository_git_config.dart';

/// Input properties used for looking up and filtering CodeRepository resources.
class const CodeRepositoryState({
  /// ARN assigned by AWS to this Code Repository.
  final pulumi.Input<String?>? arn,

  /// The name of the Code Repository (must be unique).
  final pulumi.Input<String?>? codeRepositoryName,

  /// Specifies details about the repository. see Git Config details below.
  final pulumi.Input<CodeRepositoryGitConfig?>? gitConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'codeRepositoryName': ?codeRepositoryName,
      'gitConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CodeRepositoryGitConfig,
            Map<String, dynamic>
          >(gitConfig, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      codeRepositoryName: pulumi.decodeOptionalInput(
        map['codeRepositoryName'],
        pulumi.decodeString,
      ),
      gitConfig: pulumi.decodeOptionalObjectInput(
        map['gitConfig'],
        CodeRepositoryGitConfig.fromMap,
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
    );
  }
}
