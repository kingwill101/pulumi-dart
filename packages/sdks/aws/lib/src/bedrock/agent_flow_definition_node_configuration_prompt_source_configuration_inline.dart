// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration_prompt_source_configuration_inline_inference_configuration.dart';
import 'agent_flow_definition_node_configuration_prompt_source_configuration_inline_template_configuration.dart';

class const AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInline({
  /// Additional fields to be included in the model request for the Prompt node.
  final pulumi.Input<String?>? additionalModelRequestFields,

  /// Inference configurations for the prompt. See `definition.node.configuration.prompt.source_configuration.inline.inference_configuration` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineInferenceConfiguration?
  >?
  inferenceConfiguration,

  /// Unique identifier of the model or [inference profile](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html) to run inference with.
  required final pulumi.Input<String> modelId,

  /// Prompt and variables in the prompt that can be replaced with values at runtime. See `definition.node.configuration.prompt.source_configuration.inline.template_configuration` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfiguration?
  >?
  templateConfiguration,

  /// Type of prompt template. Valid values: `TEXT`, `CHAT`.
  required final pulumi.Input<String> templateType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalModelRequestFields': ?additionalModelRequestFields,
      'inferenceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineInferenceConfiguration,
            Map<String, dynamic>
          >(inferenceConfiguration, (value) => value.toMap()),
      'modelId': modelId,
      'templateConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfiguration,
            Map<String, dynamic>
          >(templateConfiguration, (value) => value.toMap()),
      'templateType': templateType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalModelRequestFields: pulumi.decodeOptionalInput(
        map['additionalModelRequestFields'],
        pulumi.decodeString,
      ),
      inferenceConfiguration: pulumi.decodeOptionalObjectInput(
        map['inferenceConfiguration'],
        AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineInferenceConfiguration
            .fromMap,
      ),
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      templateConfiguration: pulumi.decodeOptionalObjectInput(
        map['templateConfiguration'],
        AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfiguration
            .fromMap,
      ),
      templateType: pulumi.decodeInput(
        map['templateType'],
        pulumi.decodeString,
      ),
    );
  }
}
