// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'code_repository_git_config.dart';

/// {@template pulumi_sagemaker_code_repository_code_repository_args_doc}
/// The set of arguments for CodeRepository.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_code_repository_code_repository_args_doc}
class const CodeRepositoryArgs({
  /// The name of the Code Repository (must be unique).
  required final pulumi.Input<String> codeRepositoryName,

  /// Specifies details about the repository. see Git Config details below.
  required final pulumi.Input<CodeRepositoryGitConfig> gitConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeRepositoryName': codeRepositoryName,
      'gitConfig':
          pulumi.Input.mapInputValue<
            CodeRepositoryGitConfig,
            Map<String, dynamic>
          >(gitConfig, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeRepositoryName: pulumi.decodeInput(
        map['codeRepositoryName'],
        pulumi.decodeString,
      ),
      gitConfig: pulumi.decodeObjectInput(
        map['gitConfig'],
        CodeRepositoryGitConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
