// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3_agent_git_integration_settings_github_settings_response.dart';

/// Settings for connecting to Git repository for an agent.
class const GoogleCloudDialogflowCxV3AgentGitIntegrationSettingsResponse({
  /// GitHub settings.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3AgentGitIntegrationSettingsGithubSettingsResponse
  >
  githubSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'githubSettings':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3AgentGitIntegrationSettingsGithubSettingsResponse,
            Map<String, dynamic>
          >(githubSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      githubSettings: pulumi.decodeObjectInput(
        map['githubSettings'],
        GoogleCloudDialogflowCxV3AgentGitIntegrationSettingsGithubSettingsResponse
            .fromMap,
      ),
    );
  }
}
