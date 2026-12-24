// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_memory_bank_config_structured_memory_config_schema_config.dart';

class const AiReasoningEngineContextSpecMemoryBankConfigStructuredMemoryConfig({
  /// Optional. List of schema configs that this structured memory config applies to.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AiReasoningEngineContextSpecMemoryBankConfigStructuredMemoryConfigSchemaConfig
    >?
  >?
  schemaConfigs,

  /// Optional. List of scope keys that this structured memory config applies to.
  final pulumi.Input<List<String>?>? scopeKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemaConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AiReasoningEngineContextSpecMemoryBankConfigStructuredMemoryConfigSchemaConfig
            >,
            List<Map<String, dynamic>>
          >(
            schemaConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AiReasoningEngineContextSpecMemoryBankConfigStructuredMemoryConfigSchemaConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scopeKeys': ?scopeKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaConfigs: pulumi.decodeOptionalInput(
        map['schemaConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiReasoningEngineContextSpecMemoryBankConfigStructuredMemoryConfigSchemaConfig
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
