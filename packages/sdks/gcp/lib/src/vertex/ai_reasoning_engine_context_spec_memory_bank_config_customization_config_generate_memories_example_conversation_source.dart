// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_memory_bank_config_customization_config_generate_memories_example_conversation_source_event.dart';

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSource({
  /// Represents the input conversation events for the example.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEvent
    >?
  >?
  events,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'events':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEvent
            >,
            List<Map<String, dynamic>>
          >(
            events,
            (value) =>
                pulumi.Input.encodeList<
                  AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEvent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeObjectList(
          value,
          AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEvent
              .fromMap,
        ),
      ),
    );
  }
}
