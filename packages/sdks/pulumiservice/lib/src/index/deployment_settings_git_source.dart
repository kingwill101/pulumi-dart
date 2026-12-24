// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_settings_git_source_git_auth.dart';

/// Git source settings for a deployment.
class const DeploymentSettingsGitSource({
  /// The branch to deploy. One of either `branch` or `commit` must be specified.
  final pulumi.Input<String?>? branch,

  /// The commit to deploy. One of either `branch` or `commit` must be specified.
  final pulumi.Input<String?>? commit,

  /// Git authentication configuration for this deployment. Should not be specified if there are `gitHub` settings for this deployment.
  final pulumi.Input<DeploymentSettingsGitSourceGitAuth?>? gitAuth,

  /// The directory within the repository where the Pulumi.yaml is located.
  final pulumi.Input<String?>? repoDir,

  /// The repository URL to use for git settings. Should not be specified if there are `gitHub` settings for this deployment.
  final pulumi.Input<String?>? repoUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'commit': ?commit,
      'gitAuth':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsGitSourceGitAuth,
            Map<String, dynamic>
          >(gitAuth, (value) => value.toMap()),
      'repoDir': ?repoDir,
      'repoUrl': ?repoUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      commit: pulumi.decodeOptionalInput(map['commit'], pulumi.decodeString),
      gitAuth: pulumi.decodeOptionalObjectInput(
        map['gitAuth'],
        DeploymentSettingsGitSourceGitAuth.fromMap,
      ),
      repoDir: pulumi.decodeOptionalInput(map['repoDir'], pulumi.decodeString),
      repoUrl: pulumi.decodeOptionalInput(map['repoUrl'], pulumi.decodeString),
    );
  }
}
