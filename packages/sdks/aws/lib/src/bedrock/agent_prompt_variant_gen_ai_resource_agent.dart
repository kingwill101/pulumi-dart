// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentPromptVariantGenAiResourceAgent({
  /// ARN of the agent with which to use the prompt.
  required final pulumi.Input<String> agentIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'agentIdentifier': agentIdentifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentIdentifier: pulumi.decodeInput(
        map['agentIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
