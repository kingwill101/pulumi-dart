// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_memory_strategy_memory_record_schema_metadata_schema_extraction_config_llm_extraction_config.dart';

class const AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfig({
  /// Model-based extraction configuration. See `llmExtractionConfig` Block below.
  final pulumi.Input<
    AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfig?
  >?
  llmExtractionConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'llmExtractionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfig,
            Map<String, dynamic>
          >(llmExtractionConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      llmExtractionConfig: pulumi.decodeOptionalObjectInput(
        map['llmExtractionConfig'],
        AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfig
            .fromMap,
      ),
    );
  }
}
