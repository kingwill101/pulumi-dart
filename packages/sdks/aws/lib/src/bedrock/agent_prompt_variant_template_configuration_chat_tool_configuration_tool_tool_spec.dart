// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant_template_configuration_chat_tool_configuration_tool_tool_spec_input_schema.dart';

class const AgentPromptVariantTemplateConfigurationChatToolConfigurationToolToolSpec({
  /// Description of the tool.
  final pulumi.Input<String?>? description,

  /// Input schema of the tool. See `inputSchema` Block for more information.
  final pulumi.Input<
    AgentPromptVariantTemplateConfigurationChatToolConfigurationToolToolSpecInputSchema?
  >?
  inputSchema,

  /// Name of the tool.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'inputSchema':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantTemplateConfigurationChatToolConfigurationToolToolSpecInputSchema,
            Map<String, dynamic>
          >(inputSchema, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      inputSchema: pulumi.decodeOptionalObjectInput(
        map['inputSchema'],
        AgentPromptVariantTemplateConfigurationChatToolConfigurationToolToolSpecInputSchema
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
