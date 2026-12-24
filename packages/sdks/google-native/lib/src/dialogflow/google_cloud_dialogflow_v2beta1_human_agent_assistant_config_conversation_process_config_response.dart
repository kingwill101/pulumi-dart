// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Config to process conversation.
class const GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigConversationProcessConfigResponse({
  /// Number of recent non-small-talk sentences to use as context for article and FAQ suggestion
  required final pulumi.Input<int> recentSentencesCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'recentSentencesCount': recentSentencesCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recentSentencesCount: pulumi.decodeInput(
        map['recentSentencesCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
