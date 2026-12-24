// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_memory_bank_config_customization_config_generate_memories_example_generated_memory_topic.dart';

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleGeneratedMemory({
  /// Represents the fact to generate a memory from.
  required final pulumi.Input<String> fact,

  /// Represents the list of topics that the memory should be associated with.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleGeneratedMemoryTopic
    >?
  >?
  topics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fact': fact,
      'topics':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleGeneratedMemoryTopic
            >,
            List<Map<String, dynamic>>
          >(
            topics,
            (value) =>
                pulumi.Input.encodeList<
                  AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleGeneratedMemoryTopic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fact: pulumi.decodeInput(map['fact'], pulumi.decodeString),
      topics: pulumi.decodeOptionalInput(
        map['topics'],
        (value) => pulumi.decodeObjectList(
          value,
          AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleGeneratedMemoryTopic
              .fromMap,
        ),
      ),
    );
  }
}
