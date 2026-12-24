// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_control_slot_github_action_configuration.dart';

/// Input properties used for looking up and filtering SourceControlSlot resources.
class const SourceControlSlotState({
  /// The URL for the repository. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? branch,

  /// A `githubActionConfiguration` block as detailed below. Changing this forces a new resource to be created.
  final pulumi.Input<SourceControlSlotGithubActionConfiguration?>?
  githubActionConfiguration,

  /// The branch name to use for deployments. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? repoUrl,

  /// Should the Deployment Rollback be enabled? Defaults to `false` Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? rollbackEnabled,

  /// The SCM Type in use. This value is decoded by the service from the repository information supplied.
  final pulumi.Input<String?>? scmType,

  /// The ID of the Linux or Windows Web App Slot. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Function App Slots are not supported at this time.
  final pulumi.Input<String?>? slotId,

  /// Should the Slot use local Git configuration. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? useLocalGit,

  /// Should code be deployed manually. Set to `true` to disable continuous integration, such as webhooks into online repos such as GitHub. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? useManualIntegration,

  /// The repository specified is Mercurial. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? useMercurial,

  /// Indicates if the Slot uses a GitHub action for deployment. This value is decoded by the service from the repository information supplied.
  final pulumi.Input<bool?>? usesGithubAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'githubActionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SourceControlSlotGithubActionConfiguration,
            Map<String, dynamic>
          >(githubActionConfiguration, (value) => value.toMap()),
      'repoUrl': ?repoUrl,
      'rollbackEnabled': ?rollbackEnabled,
      'scmType': ?scmType,
      'slotId': ?slotId,
      'useLocalGit': ?useLocalGit,
      'useManualIntegration': ?useManualIntegration,
      'useMercurial': ?useMercurial,
      'usesGithubAction': ?usesGithubAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      githubActionConfiguration: pulumi.decodeOptionalObjectInput(
        map['githubActionConfiguration'],
        SourceControlSlotGithubActionConfiguration.fromMap,
      ),
      repoUrl: pulumi.decodeOptionalInput(map['repoUrl'], pulumi.decodeString),
      rollbackEnabled: pulumi.decodeOptionalInput(
        map['rollbackEnabled'],
        pulumi.decodeBool,
      ),
      scmType: pulumi.decodeOptionalInput(map['scmType'], pulumi.decodeString),
      slotId: pulumi.decodeOptionalInput(map['slotId'], pulumi.decodeString),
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
