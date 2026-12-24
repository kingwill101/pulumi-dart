// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_control_github_action_configuration.dart';

/// Input properties used for looking up and filtering SourceControl resources.
class const SourceControlState({
  /// The ID of the Windows or Linux Web App. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Function apps are not supported at this time.
  final pulumi.Input<String?>? appId,

  /// The branch name to use for deployments. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? branch,

  /// A `githubActionConfiguration` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<SourceControlGithubActionConfiguration?>?
  githubActionConfiguration,

  /// The URL for the repository. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? repoUrl,

  /// Should the Deployment Rollback be enabled? Defaults to `false`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Azure can typically set this value automatically based on the `repoUrl` value.
  final pulumi.Input<bool?>? rollbackEnabled,

  /// The SCM Type in use. This value is decoded by the service from the repository information supplied.
  final pulumi.Input<String?>? scmType,

  /// Should the App use local Git configuration. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? useLocalGit,

  /// Should code be deployed manually. Set to `false` to enable continuous integration, such as webhooks into online repos such as GitHub. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? useManualIntegration,

  /// The repository specified is Mercurial. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? useMercurial,

  /// Indicates if the Slot uses a GitHub action for deployment. This value is decoded by the service from the repository information supplied.
  final pulumi.Input<bool?>? usesGithubAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'branch': ?branch,
      'githubActionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SourceControlGithubActionConfiguration,
            Map<String, dynamic>
          >(githubActionConfiguration, (value) => value.toMap()),
      'repoUrl': ?repoUrl,
      'rollbackEnabled': ?rollbackEnabled,
      'scmType': ?scmType,
      'useLocalGit': ?useLocalGit,
      'useManualIntegration': ?useManualIntegration,
      'useMercurial': ?useMercurial,
      'usesGithubAction': ?usesGithubAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      githubActionConfiguration: pulumi.decodeOptionalObjectInput(
        map['githubActionConfiguration'],
        SourceControlGithubActionConfiguration.fromMap,
      ),
      repoUrl: pulumi.decodeOptionalInput(map['repoUrl'], pulumi.decodeString),
      rollbackEnabled: pulumi.decodeOptionalInput(
        map['rollbackEnabled'],
        pulumi.decodeBool,
      ),
      scmType: pulumi.decodeOptionalInput(map['scmType'], pulumi.decodeString),
      useLocalGit: pulumi.decodeOptionalInput(
        map['useLocalGit'],
        pulumi.decodeBool,
      ),
      useManualIntegration: pulumi.decodeOptionalInput(
        map['useManualIntegration'],
        pulumi.decodeBool,
      ),
      useMercurial: pulumi.decodeOptionalInput(
        map['useMercurial'],
        pulumi.decodeBool,
      ),
      usesGithubAction: pulumi.decodeOptionalInput(
        map['usesGithubAction'],
        pulumi.decodeBool,
      ),
    );
  }
}
