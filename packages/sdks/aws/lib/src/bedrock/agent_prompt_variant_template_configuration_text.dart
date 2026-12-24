// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant_template_configuration_text_cache_point.dart';
import 'agent_prompt_variant_template_configuration_text_input_variable.dart';

class const AgentPromptVariantTemplateConfigurationText({
  final pulumi.Input<AgentPromptVariantTemplateConfigurationTextCachePoint?>?
  cachePoint,
  final pulumi.Input<
    List<AgentPromptVariantTemplateConfigurationTextInputVariable>?
  >?
  inputVariables,
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cachePoint':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantTemplateConfigurationTextCachePoint,
            Map<String, dynamic>
          >(cachePoint, (value) => value.toMap()),
      'inputVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPromptVariantTemplateConfigurationTextInputVariable>,
            List<Map<String, dynamic>>
          >(
            inputVariables,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPromptVariantTemplateConfigurationTextInputVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'text': text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cachePoint: pulumi.decodeOptionalObjectInput(
        map['cachePoint'],
        AgentPromptVariantTemplateConfigurationTextCachePoint.fromMap,
      ),
      inputVariables: pulumi.decodeOptionalInput(
        map['inputVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPromptVariantTemplateConfigurationTextInputVariable.fromMap,
        ),
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
