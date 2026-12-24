// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationResource({
  /// ARN of the prompt from Prompt management.
  required final pulumi.Input<String> promptArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'promptArn': promptArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      promptArn: pulumi.decodeInput(map['promptArn'], pulumi.decodeString),
    );
  }
}
