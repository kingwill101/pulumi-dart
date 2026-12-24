// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_memory_bank_config_customization_config_generate_memories_example_conversation_source_event_content_part.dart';

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContent({
  /// A list of Part objects that make up a single message.
  /// Structure is documented below.
  required final pulumi.Input<
    List<
      AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPart
    >
  >
  parts,

  /// The producer of the content. Must be either 'user' or 'model'. If not set, the service will default to 'user'.
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parts':
          pulumi.Input.mapInputValue<
            List<
              AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPart
            >,
            List<Map<String, dynamic>>
          >(
            parts,
            (value) =>
                pulumi.Input.encodeList<
                  AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPart,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'role': ?role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parts: pulumi.decodeInput(
        map['parts'],
        (value) => pulumi.decodeObjectList(
          value,
          AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPart
              .fromMap,
        ),
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
