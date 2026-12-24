// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxAgentAnswerFeedbackSettings({
  /// If enabled, end users will be able to provide [answer feedback](https://cloud.google.com/dialogflow/cx/docs/reference/rest/v3/projects.locations.agents.sessions/submitAnswerFeedback#body.AnswerFeedback)
  /// to Dialogflow responses. Feature works only if interaction logging is enabled in the Dialogflow agent.
  final pulumi.Input<bool?>? enableAnswerFeedback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableAnswerFeedback': ?enableAnswerFeedback};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableAnswerFeedback: pulumi.decodeOptionalInput(
        map['enableAnswerFeedback'],
        pulumi.decodeBool,
      ),
    );
  }
}
