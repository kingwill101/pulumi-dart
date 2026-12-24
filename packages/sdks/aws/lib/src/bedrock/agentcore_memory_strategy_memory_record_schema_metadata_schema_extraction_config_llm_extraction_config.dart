// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_memory_strategy_memory_record_schema_metadata_schema_extraction_config_llm_extraction_config_validation.dart';

class const AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfig({
  /// Description of what this metadata field represents.
  required final pulumi.Input<String> definition,

  /// Instructions for extraction. Supports built-in operators like `LATEST_VALUE` or custom natural-language instructions.
  final pulumi.Input<String?>? llmExtractionInstruction,

  /// Validation rules to constrain extracted values. See `validation` Block below.
  final pulumi.Input<
    AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidation?
  >?
  validation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition': definition,
      'llmExtractionInstruction': ?llmExtractionInstruction,
      'validation':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidation,
            Map<String, dynamic>
          >(validation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeInput(map['definition'], pulumi.decodeString),
      llmExtractionInstruction: pulumi.decodeOptionalInput(
        map['llmExtractionInstruction'],
        pulumi.decodeString,
      ),
      validation: pulumi.decodeOptionalObjectInput(
        map['validation'],
        AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidation
            .fromMap,
      ),
    );
  }
}
