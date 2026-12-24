// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_control_github_action_configuration.dart';

/// {@template pulumi_appservice_source_control_source_control_args_doc}
/// The set of arguments for SourceControl.
/// {@endtemplate}
/// {@macro pulumi_appservice_source_control_source_control_args_doc}
class const SourceControlArgs({
  /// The ID of the Windows or Linux Web App. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Function apps are not supported at this time.
  required final pulumi.Input<String> appId,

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

  /// Should the App use local Git configuration. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? useLocalGit,

  /// Should code be deployed manually. Set to `false` to enable continuous integration, such as webhooks into online repos such as GitHub. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? useManualIntegration,

  /// The repository specified is Mercurial. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? useMercurial,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'branch': ?branch,
      'githubActionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SourceControlGithubActionConfiguration,
            Map<String, dynamic>
          >(githubActionConfiguration, (value) => value.toMap()),
      'repoUrl': ?repoUrl,
      'rollbackEnabled': ?rollbackEnabled,
      'useLocalGit': ?useLocalGit,
      'useManualIntegration': ?useManualIntegration,
      'useMercurial': ?useMercurial,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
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
    );
  }
}
