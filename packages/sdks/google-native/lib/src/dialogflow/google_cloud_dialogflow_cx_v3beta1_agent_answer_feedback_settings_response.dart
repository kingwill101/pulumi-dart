// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for answer feedback collection.
class const GoogleCloudDialogflowCxV3beta1AgentAnswerFeedbackSettingsResponse({
  /// Optional. If enabled, end users will be able to provide answer feedback to Dialogflow responses. Feature works only if interaction logging is enabled in the Dialogflow agent.
  required final pulumi.Input<bool> enableAnswerFeedback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableAnswerFeedback': enableAnswerFeedback};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableAnswerFeedback: pulumi.decodeInput(
        map['enableAnswerFeedback'],
        pulumi.decodeBool,
      ),
    );
  }
}
