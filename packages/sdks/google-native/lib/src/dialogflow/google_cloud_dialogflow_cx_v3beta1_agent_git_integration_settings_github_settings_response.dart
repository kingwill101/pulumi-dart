// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings of integration with GitHub.
class const GoogleCloudDialogflowCxV3beta1AgentGitIntegrationSettingsGithubSettingsResponse({
  /// The access token used to authenticate the access to the GitHub repository.
  required final pulumi.Input<String> accessToken,

  /// A list of branches configured to be used from Dialogflow.
  required final pulumi.Input<List<String>> branches,

  /// The unique repository display name for the GitHub repository.
  required final pulumi.Input<String> displayName,

  /// The GitHub repository URI related to the agent.
  required final pulumi.Input<String> repositoryUri,

  /// The branch of the GitHub repository tracked for this agent.
  required final pulumi.Input<String> trackingBranch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': accessToken,
      'branches': branches,
      'displayName': displayName,
      'repositoryUri': repositoryUri,
      'trackingBranch': trackingBranch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeInput(map['accessToken'], pulumi.decodeString),
      branches: pulumi.decodeInput(
        map['branches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      repositoryUri: pulumi.decodeInput(
        map['repositoryUri'],
        pulumi.decodeString,
      ),
      trackingBranch: pulumi.decodeInput(
        map['trackingBranch'],
        pulumi.decodeString,
      ),
    );
  }
}
