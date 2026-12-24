// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentFlowDefinitionNodeConfigurationAgent({
  /// ARN of the alias of the agent to invoke.
  required final pulumi.Input<String> agentAliasArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'agentAliasArn': agentAliasArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentAliasArn: pulumi.decodeInput(
        map['agentAliasArn'],
        pulumi.decodeString,
      ),
    );
  }
}
