// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assistant_generation_config_system_instruction.dart';

class const AssistantGenerationConfig({
  /// The default language to use for the generation of the assistant response.
  /// Use an ISO 639-1 language code such as `en`.
  /// If not specified, the language will be automatically detected.
  final pulumi.Input<String?>? defaultLanguage,

  /// System instruction, also known as the prompt preamble for LLM calls.
  /// See also https://cloud.google.com/vertex-ai/generative-ai/docs/learn/prompts/system-instructions
  /// Structure is documented below.
  final pulumi.Input<AssistantGenerationConfigSystemInstruction?>?
  systemInstruction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultLanguage': ?defaultLanguage,
      'systemInstruction':
          ?pulumi.Input.mapOptionalInputValue<
            AssistantGenerationConfigSystemInstruction,
            Map<String, dynamic>
          >(systemInstruction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultLanguage: pulumi.decodeOptionalInput(
        map['defaultLanguage'],
        pulumi.decodeString,
      ),
      systemInstruction: pulumi.decodeOptionalObjectInput(
        map['systemInstruction'],
        AssistantGenerationConfigSystemInstruction.fromMap,
      ),
    );
  }
}
