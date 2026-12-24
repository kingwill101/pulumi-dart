// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'code_compilation_config_response.dart';
import 'compilation_error_response.dart';

/// Result data returned by getCompilationResult.
class const GetCompilationResultResult({
  /// Immutable. If set, fields of `code_compilation_config` override the default compilation settings that are specified in dataform.json.
  final CodeCompilationConfigResponse? codeCompilationConfig,

  /// Errors encountered during project compilation.
  final List<CompilationErrorResponse>? compilationErrors,

  /// The version of `@dataform/core` that was used for compilation.
  final String? dataformCoreVersion,

  /// Immutable. Git commit/tag/branch name at which the repository should be compiled. Must exist in the remote repository. Examples: - a commit SHA: `12ade345` - a tag: `tag1` - a branch name: `branch1`
  final String? gitCommitish,

  /// The compilation result's name.
  final String? name,

  /// Immutable. The name of the release config to compile. The release config's 'current_compilation_result' field will be updated to this compilation result. Must be in the format `projects/*/locations/*/repositories/*/releaseConfigs/*`.
  final String? releaseConfig,

  /// The fully resolved Git commit SHA of the code that was compiled. Not set for compilation results whose source is a workspace.
  final String? resolvedGitCommitSha,

  /// Immutable. The name of the workspace to compile. Must be in the format `projects/*/locations/*/repositories/*/workspaces/*`.
  final String? workspace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeCompilationConfig': ?codeCompilationConfig?.toMap(),
      'compilationErrors': ?switch (compilationErrors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CompilationErrorResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataformCoreVersion': ?dataformCoreVersion,
      'gitCommitish': ?gitCommitish,
      'name': ?name,
      'releaseConfig': ?releaseConfig,
      'resolvedGitCommitSha': ?resolvedGitCommitSha,
      'workspace': ?workspace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeCompilationConfig: pulumi.decodeNullableObject(
        map['codeCompilationConfig'],
        CodeCompilationConfigResponse.fromMap,
      ),
      compilationErrors: pulumi.decodeOptional(
        map['compilationErrors'],
        (value) =>
            pulumi.decodeObjectList(value, CompilationErrorResponse.fromMap),
      ),
      dataformCoreVersion: pulumi.decodeOptional(
        map['dataformCoreVersion'],
        pulumi.decodeString,
      ),
      gitCommitish: pulumi.decodeOptional(
        map['gitCommitish'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      releaseConfig: pulumi.decodeOptional(
        map['releaseConfig'],
        pulumi.decodeString,
      ),
      resolvedGitCommitSha: pulumi.decodeOptional(
        map['resolvedGitCommitSha'],
        pulumi.decodeString,
      ),
      workspace: pulumi.decodeOptional(map['workspace'], pulumi.decodeString),
    );
  }
}
