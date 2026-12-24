// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_prompt_override_configuration_prompt_configuration.dart';

class const AgentAgentPromptOverrideConfiguration({
  /// ARN of the Lambda function to use when parsing the raw foundation model output in parts of the agent sequence. If you specify this field, at least one of the `promptConfigurations` blocks must contain a `parserMode` value that is set to `OVERRIDDEN`.
  required final pulumi.Input<String> overrideLambda,

  /// Configurations to override a prompt template in one part of an agent sequence. See `promptConfigurations` Block for details.
  required final pulumi.Input<
    List<AgentAgentPromptOverrideConfigurationPromptConfiguration>
  >
  promptConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'overrideLambda': overrideLambda,
      'promptConfigurations':
          pulumi.Input.mapInputValue<
            List<AgentAgentPromptOverrideConfigurationPromptConfiguration>,
            List<Map<String, dynamic>>
          >(
            promptConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentAgentPromptOverrideConfigurationPromptConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      overrideLambda: pulumi.decodeInput(
        map['overrideLambda'],
        pulumi.decodeString,
      ),
      promptConfigurations: pulumi.decodeInput(
        map['promptConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentAgentPromptOverrideConfigurationPromptConfiguration.fromMap,
        ),
      ),
    );
  }
}
