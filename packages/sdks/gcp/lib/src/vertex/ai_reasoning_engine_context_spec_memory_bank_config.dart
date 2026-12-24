// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_memory_bank_config_customization_config.dart';
import 'ai_reasoning_engine_context_spec_memory_bank_config_generation_config.dart';
import 'ai_reasoning_engine_context_spec_memory_bank_config_similarity_search_config.dart';
import 'ai_reasoning_engine_context_spec_memory_bank_config_structured_memory_config.dart';
import 'ai_reasoning_engine_context_spec_memory_bank_config_ttl_config.dart';

class const AiReasoningEngineContextSpecMemoryBankConfig({
  /// Optional. Customization configs for how Agent Engine sub-resources manage context at different scope levels.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfig>?
  >?
  customizationConfigs,

  /// If true, no memory revisions will be created for any requests to the Memory Bank.
  final pulumi.Input<bool?>? disableMemoryRevisions,

  /// Configuration for how to generate memories for the Memory Bank.
  /// Structure is documented below.
  final pulumi.Input<
    AiReasoningEngineContextSpecMemoryBankConfigGenerationConfig?
  >?
  generationConfig,

  /// Configuration for how to perform similarity search on memories.
  /// Structure is documented below.
  final pulumi.Input<
    AiReasoningEngineContextSpecMemoryBankConfigSimilaritySearchConfig?
  >?
  similaritySearchConfig,

  /// Optional. Structured memory configurations for Agent Engine sub-resources.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiReasoningEngineContextSpecMemoryBankConfigStructuredMemoryConfig>?
  >?
  structuredMemoryConfigs,

  /// Configuration for automatic TTL ("time-to-live") of the memories in the Memory Bank.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineContextSpecMemoryBankConfigTtlConfig?>?
  ttlConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customizationConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfig
            >,
            List<Map<String, dynamic>>
          >(
            customizationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disableMemoryRevisions': ?disableMemoryRevisions,
      'generationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineContextSpecMemoryBankConfigGenerationConfig,
            Map<String, dynamic>
          >(generationConfig, (value) => value.toMap()),
      'similaritySearchConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineContextSpecMemoryBankConfigSimilaritySearchConfig,
            Map<String, dynamic>
          >(similaritySearchConfig, (value) => value.toMap()),
      'structuredMemoryConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AiReasoningEngineContextSpecMemoryBankConfigStructuredMemoryConfig
            >,
            List<Map<String, dynamic>>
          >(
            structuredMemoryConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AiReasoningEngineContextSpecMemoryBankConfigStructuredMemoryConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ttlConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineContextSpecMemoryBankConfigTtlConfig,
            Map<String, dynamic>
          >(ttlConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customizationConfigs: pulumi.decodeOptionalInput(
        map['customizationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfig
              .fromMap,
        ),
      ),
      disableMemoryRevisions: pulumi.decodeOptionalInput(
        map['disableMemoryRevisions'],
        pulumi.decodeBool,
      ),
      generationConfig: pulumi.decodeOptionalObjectInput(
        map['generationConfig'],
        AiReasoningEngineContextSpecMemoryBankConfigGenerationConfig.fromMap,
      ),
      similaritySearchConfig: pulumi.decodeOptionalObjectInput(
        map['similaritySearchConfig'],
        AiReasoningEngineContextSpecMemoryBankConfigSimilaritySearchConfig
            .fromMap,
      ),
      structuredMemoryConfigs: pulumi.decodeOptionalInput(
        map['structuredMemoryConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiReasoningEngineContextSpecMemoryBankConfigStructuredMemoryConfig
              .fromMap,
        ),
      ),
      ttlConfig: pulumi.decodeOptionalObjectInput(
        map['ttlConfig'],
        AiReasoningEngineContextSpecMemoryBankConfigTtlConfig.fromMap,
      ),
    );
  }
}
