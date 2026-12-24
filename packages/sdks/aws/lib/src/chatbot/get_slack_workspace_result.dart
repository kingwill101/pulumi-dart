// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSlackWorkspace.
class const GetSlackWorkspaceResult({
  final String? region,

  /// ID of the Slack Workspace assigned by AWS Chatbot.
  final String? slackTeamId,
  final String? slackTeamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'slackTeamId': ?slackTeamId,
      'slackTeamName': ?slackTeamName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      slackTeamId: pulumi.decodeOptional(
        map['slackTeamId'],
        pulumi.decodeString,
      ),
      slackTeamName: pulumi.decodeOptional(
        map['slackTeamName'],
        pulumi.decodeString,
      ),
    );
  }
}
