// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_memory_strategy_memory_record_schema_metadata_schema_extraction_config.dart';

class const AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchema({
  /// Configuration for extracting this metadata value from conversational content. Applicable only when `extractionType` is `LLM_INFERRED`. See `extractionConfig` Block below.
  final pulumi.Input<
    AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfig?
  >?
  extractionConfig,

  /// Whether the metadata value is extracted by the LLM or passed through deterministically from the event. Valid values: `LLM_INFERRED`, `STRICTLY_CONSISTENT`.
  final pulumi.Input<String?>? extractionType,

  /// Metadata field name. Must match an indexed key to be queryable via metadata filters.
  required final pulumi.Input<String> key,

  /// Metadata value type. Valid values: `STRING`, `STRINGLIST`, `NUMBER`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extractionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfig,
            Map<String, dynamic>
          >(extractionConfig, (value) => value.toMap()),
      'extractionType': ?extractionType,
      'key': key,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extractionConfig: pulumi.decodeOptionalObjectInput(
        map['extractionConfig'],
        AgentcoreMemoryStrategyMemoryRecordSchemaMetadataSchemaExtractionConfig
            .fromMap,
      ),
      extractionType: pulumi.decodeOptionalInput(
        map['extractionType'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
