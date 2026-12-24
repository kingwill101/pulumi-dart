// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'github_action_configuration.dart';

/// {@template pulumi_app_container_apps_source_control_args_doc}
/// The set of arguments for ContainerAppsSourceControl.
/// {@endtemplate}
/// {@macro pulumi_app_container_apps_source_control_args_doc}
class const ContainerAppsSourceControlArgs({
  /// The branch which will trigger the auto deployment
  final pulumi.Input<String?>? branch,

  /// Name of the Container App.
  required final pulumi.Input<String> containerAppName,

  /// Container App Revision Template with all possible settings and the
  /// defaults if user did not provide them. The defaults are populated
  /// as they were at the creation time
  final pulumi.Input<GithubActionConfiguration?>? githubActionConfiguration,

  /// The repo url which will be integrated to ContainerApp.
  final pulumi.Input<String?>? repoUrl,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Container App SourceControl.
  final pulumi.Input<String?>? sourceControlName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'containerAppName': containerAppName,
      'githubActionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GithubActionConfiguration,
            Map<String, dynamic>
          >(githubActionConfiguration, (value) => value.toMap()),
      'repoUrl': ?repoUrl,
      'resourceGroupName': resourceGroupName,
      'sourceControlName': ?sourceControlName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      containerAppName: pulumi.decodeInput(
        map['containerAppName'],
        pulumi.decodeString,
      ),
      githubActionConfiguration: pulumi.decodeOptionalObjectInput(
        map['githubActionConfiguration'],
        GithubActionConfiguration.fromMap,
      ),
      repoUrl: pulumi.decodeOptionalInput(map['repoUrl'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceControlName: pulumi.decodeOptionalInput(
        map['sourceControlName'],
        pulumi.decodeString,
      ),
    );
  }
}
