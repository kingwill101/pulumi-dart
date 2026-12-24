// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiEvaluationItemEvaluationRequestPromptUserScenario({
  /// The plan for the conversation, used to drive the multi-turn agent run and
  /// generate the simulated agent evaluation dataset.
  required final pulumi.Input<String> conversationPlan,

  /// The prompt that starts the conversation between the simulated user and
  /// the agent under test.
  required final pulumi.Input<String> startingPrompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationPlan': conversationPlan,
      'startingPrompt': startingPrompt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationPlan: pulumi.decodeInput(
        map['conversationPlan'],
        pulumi.decodeString,
      ),
      startingPrompt: pulumi.decodeInput(
        map['startingPrompt'],
        pulumi.decodeString,
      ),
    );
  }
}
