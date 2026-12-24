// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_agent_git_integration_settings_github_settings.dart';

class const CxAgentGitIntegrationSettings({
  /// Settings of integration with GitHub.
  /// Structure is documented below.
  final pulumi.Input<CxAgentGitIntegrationSettingsGithubSettings?>?
  githubSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'githubSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CxAgentGitIntegrationSettingsGithubSettings,
            Map<String, dynamic>
          >(githubSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      githubSettings: pulumi.decodeOptionalObjectInput(
        map['githubSettings'],
        CxAgentGitIntegrationSettingsGithubSettings.fromMap,
      ),
    );
  }
}
