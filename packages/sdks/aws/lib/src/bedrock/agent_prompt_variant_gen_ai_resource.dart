// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant_gen_ai_resource_agent.dart';

class const AgentPromptVariantGenAiResource({
  /// Amazon Bedrock agent with which to use the prompt. See `agent` Block for more information.
  final pulumi.Input<AgentPromptVariantGenAiResourceAgent?>? agent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agent':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantGenAiResourceAgent,
            Map<String, dynamic>
          >(agent, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agent: pulumi.decodeOptionalObjectInput(
        map['agent'],
        AgentPromptVariantGenAiResourceAgent.fromMap,
      ),
    );
  }
}
