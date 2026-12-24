// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_memory_strategy_memory_record_schema_metadata_schema_extraction_config_llm_extraction_config_validation_number_validation.dart';
import 'agentcore_memory_strategy_memory_record_schema_metadata_schema_extraction_config_llm_extraction_config_validation_string_list_validation.dart';
import 'agentcore_memory_strategy_memory_record_schema_metadata_schema_extraction_config_llm_extraction_config_validation_string_validation.dart';

class const AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidation({
  /// Validation for `NUMBER` fields. See `numberValidation` Block below.
  final pulumi.Input<
    AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidationNumberValidation?
  >?
  numberValidation,

  /// Validation for `STRINGLIST` fields. See `stringListValidation` Block below.
  final pulumi.Input<
    AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidationStringListValidation?
  >?
  stringListValidation,

  /// Validation for `STRING` fields. See `stringValidation` Block below.
  final pulumi.Input<
    AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidationStringValidation?
  >?
  stringValidation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numberValidation':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidationNumberValidation,
            Map<String, dynamic>
          >(numberValidation, (value) => value.toMap()),
      'stringListValidation':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidationStringListValidation,
            Map<String, dynamic>
          >(stringListValidation, (value) => value.toMap()),
      'stringValidation':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidationStringValidation,
            Map<String, dynamic>
          >(stringValidation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numberValidation: pulumi.decodeOptionalObjectInput(
        map['numberValidation'],
        AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidationNumberValidation
            .fromMap,
      ),
      stringListValidation: pulumi.decodeOptionalObjectInput(
        map['stringListValidation'],
        AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidationStringListValidation
            .fromMap,
      ),
      stringValidation: pulumi.decodeOptionalObjectInput(
        map['stringValidation'],
        AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfigLlmExtractionConfigValidationStringValidation
            .fromMap,
      ),
    );
  }
}
