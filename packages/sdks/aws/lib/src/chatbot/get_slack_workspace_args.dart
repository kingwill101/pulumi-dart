// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_chatbot_get_slack_workspace_get_slack_workspace_args_doc}
/// Arguments for getSlackWorkspace.
/// {@endtemplate}
/// {@macro pulumi_chatbot_get_slack_workspace_get_slack_workspace_args_doc}
class const GetSlackWorkspaceArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Slack workspace name configured with AWS Chatbot.
  required final pulumi.Input<String> slackTeamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'slackTeamName': slackTeamName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      slackTeamName: pulumi.decodeInput(
        map['slackTeamName'],
        pulumi.decodeString,
      ),
    );
  }
}
