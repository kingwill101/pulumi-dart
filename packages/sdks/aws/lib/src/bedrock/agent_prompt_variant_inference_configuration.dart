// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant_inference_configuration_text.dart';

class const AgentPromptVariantInferenceConfiguration({
  /// Inference configurations for the prompt variant. See `variant.inference_configuration.text` Block for more information.
  final pulumi.Input<AgentPromptVariantInferenceConfigurationText?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'text':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantInferenceConfigurationText,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      text: pulumi.decodeOptionalObjectInput(
        map['text'],
        AgentPromptVariantInferenceConfigurationText.fromMap,
      ),
    );
  }
}
