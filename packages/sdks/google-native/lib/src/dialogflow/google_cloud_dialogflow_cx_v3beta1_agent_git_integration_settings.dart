// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_agent_git_integration_settings_github_settings.dart';

/// Settings for connecting to Git repository for an agent.
class const GoogleCloudDialogflowCxV3beta1AgentGitIntegrationSettings({
  /// GitHub settings.
  final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1AgentGitIntegrationSettingsGithubSettings?
  >?
  githubSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'githubSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1AgentGitIntegrationSettingsGithubSettings,
            Map<String, dynamic>
          >(githubSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      githubSettings: pulumi.decodeOptionalObjectInput(
        map['githubSettings'],
        GoogleCloudDialogflowCxV3beta1AgentGitIntegrationSettingsGithubSettings
            .fromMap,
      ),
    );
  }
}
