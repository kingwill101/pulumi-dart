// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_hub_action_configuration.dart';

/// {@template pulumi_web_web_app_source_control_slot_args_doc}
/// The set of arguments for WebAppSourceControlSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_source_control_slot_args_doc}
class const WebAppSourceControlSlotArgs({
  /// Name of branch to use for deployment.
  final pulumi.Input<String?>? branch,

  /// &lt;code&gt;true&lt;/code&gt; to enable deployment rollback; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? deploymentRollbackEnabled,

  /// If GitHub Action is selected, than the associated configuration.
  final pulumi.Input<GitHubActionConfiguration?>? gitHubActionConfiguration,

  /// &lt;code&gt;true&lt;/code&gt; if this is deployed via GitHub action.
  final pulumi.Input<bool?>? isGitHubAction,

  /// &lt;code&gt;true&lt;/code&gt; to limit to manual integration; &lt;code&gt;false&lt;/code&gt; to enable continuous integration (which configures webhooks into online repos like GitHub).
  final pulumi.Input<bool?>? isManualIntegration,

  /// &lt;code&gt;true&lt;/code&gt; for a Mercurial repository; &lt;code&gt;false&lt;/code&gt; for a Git repository.
  final pulumi.Input<bool?>? isMercurial,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// Repository or source control URL.
  final pulumi.Input<String?>? repoUrl,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. If a slot is not specified, the API will get the source control configuration for the production slot.
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'deploymentRollbackEnabled': ?deploymentRollbackEnabled,
      'gitHubActionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GitHubActionConfiguration,
            Map<String, dynamic>
          >(gitHubActionConfiguration, (value) => value.toMap()),
      'isGitHubAction': ?isGitHubAction,
      'isManualIntegration': ?isManualIntegration,
      'isMercurial': ?isMercurial,
      'kind': ?kind,
      'name': name,
      'repoUrl': ?repoUrl,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      deploymentRollbackEnabled: pulumi.decodeOptionalInput(
        map['deploymentRollbackEnabled'],
        pulumi.decodeBool,
      ),
      gitHubActionConfiguration: pulumi.decodeOptionalObjectInput(
        map['gitHubActionConfiguration'],
        GitHubActionConfiguration.fromMap,
      ),
      isGitHubAction: pulumi.decodeOptionalInput(
        map['isGitHubAction'],
        pulumi.decodeBool,
      ),
      isManualIntegration: pulumi.decodeOptionalInput(
        map['isManualIntegration'],
        pulumi.decodeBool,
      ),
      isMercurial: pulumi.decodeOptionalInput(
        map['isMercurial'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      repoUrl: pulumi.decodeOptionalInput(map['repoUrl'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}
