// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_memory_bank_config_customization_config_generate_memories_example_conversation_source_event_content.dart';

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEvent({
  /// Represents the content of the event.
  /// Structure is documented below.
  required final pulumi.Input<
    AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContent
  >
  content,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content':
          pulumi.Input.mapInputValue<
            AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContent,
            Map<String, dynamic>
          >(content, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeObjectInput(
        map['content'],
        AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContent
            .fromMap,
      ),
    );
  }
}
