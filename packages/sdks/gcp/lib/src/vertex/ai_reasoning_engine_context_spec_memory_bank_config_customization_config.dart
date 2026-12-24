// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_memory_bank_config_customization_config_consolidation_config.dart';
import 'ai_reasoning_engine_context_spec_memory_bank_config_customization_config_generate_memories_example.dart';
import 'ai_reasoning_engine_context_spec_memory_bank_config_customization_config_memory_topic.dart';

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfig({
  /// Optional. Configuration for how many memory revisions Memory Bank considers when consolidating each memory candidate.
  /// Structure is documented below.
  final pulumi.Input<
    AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigConsolidationConfig?
  >?
  consolidationConfig,

  /// Indicates whether natural language memory generation should be disabled.
  final pulumi.Input<bool?>? disableNaturalLanguageMemories,

  /// Optional. Generate memories in the third person if set to true.
  final pulumi.Input<bool?>? enableThirdPersonMemories,

  /// Provides examples of how to generate memories for a particular scope.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExample
    >?
  >?
  generateMemoriesExamples,

  /// Optional. List of topics that the memory should be associated with.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopic
    >?
  >?
  memoryTopics,

  /// Optional. List of scope keys that this customization config applies to.
  final pulumi.Input<List<String>?>? scopeKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consolidationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigConsolidationConfig,
            Map<String, dynamic>
          >(consolidationConfig, (value) => value.toMap()),
      'disableNaturalLanguageMemories': ?disableNaturalLanguageMemories,
      'enableThirdPersonMemories': ?enableThirdPersonMemories,
      'generateMemoriesExamples':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExample
            >,
            List<Map<String, dynamic>>
          >(
            generateMemoriesExamples,
            (value) =>
                pulumi.Input.encodeList<
                  AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExample,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memoryTopics':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopic
            >,
            List<Map<String, dynamic>>
          >(
            memoryTopics,
            (value) =>
                pulumi.Input.encodeList<
                  AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scopeKeys': ?scopeKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consolidationConfig: pulumi.decodeOptionalObjectInput(
        map['consolidationConfig'],
        AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigConsolidationConfig
            .fromMap,
      ),
      disableNaturalLanguageMemories: pulumi.decodeOptionalInput(
        map['disableNaturalLanguageMemories'],
        pulumi.decodeBool,
      ),
      enableThirdPersonMemories: pulumi.decodeOptionalInput(
        map['enableThirdPersonMemories'],
        pulumi.decodeBool,
      ),
      generateMemoriesExamples: pulumi.decodeOptionalInput(
        map['generateMemoriesExamples'],
        (value) => pulumi.decodeObjectList(
          value,
          AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExample
              .fromMap,
        ),
      ),
      memoryTopics: pulumi.decodeOptionalInput(
        map['memoryTopics'],
        (value) => pulumi.decodeObjectList(
          value,
          AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopic
              .fromMap,
        ),
      ),
      scopeKeys: pulumi.decodeOptionalInput(
        map['scopeKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
