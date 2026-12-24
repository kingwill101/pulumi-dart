// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxAgentGitIntegrationSettingsGithubSettings({
  /// The access token used to authenticate the access to the GitHub repository.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? accessToken,

  /// A list of branches configured to be used from Dialogflow.
  final pulumi.Input<List<String>?>? branches,

  /// The unique repository display name for the GitHub repository.
  final pulumi.Input<String?>? displayName,

  /// The GitHub repository URI related to the agent.
  final pulumi.Input<String?>? repositoryUri,

  /// The branch of the GitHub repository tracked for this agent.
  final pulumi.Input<String?>? trackingBranch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'branches': ?branches,
      'displayName': ?displayName,
      'repositoryUri': ?repositoryUri,
      'trackingBranch': ?trackingBranch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeString,
      ),
      branches: pulumi.decodeOptionalInput(
        map['branches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      repositoryUri: pulumi.decodeOptionalInput(
        map['repositoryUri'],
        pulumi.decodeString,
      ),
      trackingBranch: pulumi.decodeOptionalInput(
        map['trackingBranch'],
        pulumi.decodeString,
      ),
    );
  }
}
