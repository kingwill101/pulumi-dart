// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'code_compilation_config.dart';

/// {@template pulumi_dataform_v1beta1_compilation_result_args_doc}
/// The set of arguments for CompilationResult.
/// {@endtemplate}
/// {@macro pulumi_dataform_v1beta1_compilation_result_args_doc}
class const CompilationResultArgs({
  /// Immutable. If set, fields of `code_compilation_config` override the default compilation settings that are specified in dataform.json.
  final pulumi.Input<CodeCompilationConfig?>? codeCompilationConfig,

  /// Immutable. Git commit/tag/branch name at which the repository should be compiled. Must exist in the remote repository. Examples: - a commit SHA: `12ade345` - a tag: `tag1` - a branch name: `branch1`
  final pulumi.Input<String?>? gitCommitish,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Immutable. The name of the release config to compile. The release config's 'current_compilation_result' field will be updated to this compilation result. Must be in the format `projects/*/locations/*/repositories/*/releaseConfigs/*`.
  final pulumi.Input<String?>? releaseConfig,
  required final pulumi.Input<String> repositoryId,

  /// Immutable. The name of the workspace to compile. Must be in the format `projects/*/locations/*/repositories/*/workspaces/*`.
  final pulumi.Input<String?>? workspace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeCompilationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CodeCompilationConfig,
            Map<String, dynamic>
          >(codeCompilationConfig, (value) => value.toMap()),
      'gitCommitish': ?gitCommitish,
      'location': ?location,
      'project': ?project,
      'releaseConfig': ?releaseConfig,
      'repositoryId': repositoryId,
      'workspace': ?workspace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeCompilationConfig: pulumi.decodeOptionalObjectInput(
        map['codeCompilationConfig'],
        CodeCompilationConfig.fromMap,
      ),
      gitCommitish: pulumi.decodeOptionalInput(
        map['gitCommitish'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      releaseConfig: pulumi.decodeOptionalInput(
        map['releaseConfig'],
        pulumi.decodeString,
      ),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      workspace: pulumi.decodeOptionalInput(
        map['workspace'],
        pulumi.decodeString,
      ),
    );
  }
}
