// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_secondary_source_auth.dart';
import 'project_secondary_source_build_status_config.dart';
import 'project_secondary_source_git_submodules_config.dart';

class const ProjectSecondarySource({
  /// Information about the strategy CodeBuild should use when authenticating with the source code host.
  /// Detailed below.
  final pulumi.Input<ProjectSecondarySourceAuth?>? auth,

  /// Configuration block that contains information that defines how the build project
  /// reports the build status to the source provider. This option is only used when the source provider is GitHub, GitHub
  /// Enterprise, GitLab, GitLab Self Managed, or Bitbucket. `buildStatusConfig` blocks are documented below.
  final pulumi.Input<ProjectSecondarySourceBuildStatusConfig?>?
  buildStatusConfig,

  /// The build spec declaration to use for this build project's related builds. This must be set
  /// when `type` is `NO_SOURCE`. It can either be a path to a file residing in the repository to be built or a local file
  /// path leveraging the `file()` built-in.
  final pulumi.Input<String?>? buildspec,

  /// Truncate git history to this many commits. Use `0` for a `Full` checkout which you need
  /// to run commands like `git branch --show-current`.
  /// See [AWS CodePipeline User Guide: Tutorial: Use full clone with a GitHub pipeline source](https://docs.aws.amazon.com/codepipeline/latest/userguide/tutorials-github-gitclone.html)
  /// for details.
  final pulumi.Input<int?>? gitCloneDepth,

  /// Configuration block. Detailed below.
  final pulumi.Input<ProjectSecondarySourceGitSubmodulesConfig?>?
  gitSubmodulesConfig,

  /// Ignore SSL warnings when connecting to source control.
  final pulumi.Input<bool?>? insecureSsl,

  /// Location of the source code from git or s3.
  final pulumi.Input<String?>? location,

  /// Whether to report the status of a build's start and finish to your source provider.
  /// This option is valid only when your source provider is GitHub, GitHub Enterprise, GitLab, GitLab Self Managed, or
  /// Bitbucket.
  final pulumi.Input<bool?>? reportBuildStatus,

  /// An identifier for this project source. The identifier can only contain alphanumeric
  /// characters and underscores, and must be less than 128 characters in length.
  required final pulumi.Input<String> sourceIdentifier,

  /// Type of repository that contains the source code to be built. Valid values: `BITBUCKET`,
  /// `CODECOMMIT`, `CODEPIPELINE`, `GITHUB`, `GITHUB_ENTERPRISE`, `GITLAB`, `GITLAB_SELF_MANAGED`, `NO_SOURCE`, `S3`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auth':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectSecondarySourceAuth,
            Map<String, dynamic>
          >(auth, (value) => value.toMap()),
      'buildStatusConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectSecondarySourceBuildStatusConfig,
            Map<String, dynamic>
          >(buildStatusConfig, (value) => value.toMap()),
      'buildspec': ?buildspec,
      'gitCloneDepth': ?gitCloneDepth,
      'gitSubmodulesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectSecondarySourceGitSubmodulesConfig,
            Map<String, dynamic>
          >(gitSubmodulesConfig, (value) => value.toMap()),
      'insecureSsl': ?insecureSsl,
      'location': ?location,
      'reportBuildStatus': ?reportBuildStatus,
      'sourceIdentifier': sourceIdentifier,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeOptionalObjectInput(
        map['auth'],
        ProjectSecondarySourceAuth.fromMap,
      ),
      buildStatusConfig: pulumi.decodeOptionalObjectInput(
        map['buildStatusConfig'],
        ProjectSecondarySourceBuildStatusConfig.fromMap,
      ),
      buildspec: pulumi.decodeOptionalInput(
        map['buildspec'],
        pulumi.decodeString,
      ),
      gitCloneDepth: pulumi.decodeOptionalInput(
        map['gitCloneDepth'],
        pulumi.decodeInt,
      ),
      gitSubmodulesConfig: pulumi.decodeOptionalObjectInput(
        map['gitSubmodulesConfig'],
        ProjectSecondarySourceGitSubmodulesConfig.fromMap,
      ),
      insecureSsl: pulumi.decodeOptionalInput(
        map['insecureSsl'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      reportBuildStatus: pulumi.decodeOptionalInput(
        map['reportBuildStatus'],
        pulumi.decodeBool,
      ),
      sourceIdentifier: pulumi.decodeInput(
        map['sourceIdentifier'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
