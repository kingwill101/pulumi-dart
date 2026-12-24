// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'code_compilation_config.dart';

/// {@template pulumi_dataform_v1beta1_release_config_args_doc}
/// The set of arguments for ReleaseConfig.
/// {@endtemplate}
/// {@macro pulumi_dataform_v1beta1_release_config_args_doc}
class const ReleaseConfigArgs({
  /// Optional. If set, fields of `code_compilation_config` override the default compilation settings that are specified in dataform.json.
  final pulumi.Input<CodeCompilationConfig?>? codeCompilationConfig,

  /// Optional. Optional schedule (in cron format) for automatic creation of compilation results.
  final pulumi.Input<String?>? cronSchedule,

  /// Git commit/tag/branch name at which the repository should be compiled. Must exist in the remote repository. Examples: - a commit SHA: `12ade345` - a tag: `tag1` - a branch name: `branch1`
  required final pulumi.Input<String> gitCommitish,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Optional. The name of the currently released compilation result for this release config. This value is updated when a compilation result is created from this release config, or when this resource is updated by API call (perhaps to roll back to an earlier release). The compilation result must have been created using this release config. Must be in the format `projects/*/locations/*/repositories/*/compilationResults/*`.
  final pulumi.Input<String?>? releaseCompilationResult,

  /// Required. The ID to use for the release config, which will become the final component of the release config's resource name.
  required final pulumi.Input<String> releaseConfigId,
  required final pulumi.Input<String> repositoryId,

  /// Optional. Specifies the time zone to be used when interpreting cron_schedule. Must be a time zone name from the time zone database (https://en.wikipedia.org/wiki/List_of_tz_database_time_zones). If left unspecified, the default is UTC.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeCompilationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CodeCompilationConfig,
            Map<String, dynamic>
          >(codeCompilationConfig, (value) => value.toMap()),
      'cronSchedule': ?cronSchedule,
      'gitCommitish': gitCommitish,
      'location': ?location,
      'project': ?project,
      'releaseCompilationResult': ?releaseCompilationResult,
      'releaseConfigId': releaseConfigId,
      'repositoryId': repositoryId,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeCompilationConfig: pulumi.decodeOptionalObjectInput(
        map['codeCompilationConfig'],
        CodeCompilationConfig.fromMap,
      ),
      cronSchedule: pulumi.decodeOptionalInput(
        map['cronSchedule'],
        pulumi.decodeString,
      ),
      gitCommitish: pulumi.decodeInput(
        map['gitCommitish'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      releaseCompilationResult: pulumi.decodeOptionalInput(
        map['releaseCompilationResult'],
        pulumi.decodeString,
      ),
      releaseConfigId: pulumi.decodeInput(
        map['releaseConfigId'],
        pulumi.decodeString,
      ),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
