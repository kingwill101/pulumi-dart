// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_example_store_config.dart';
import 'ai_reasoning_engine_context_spec_memory_bank_config.dart';

class const AiReasoningEngineContextSpec({
  /// (Optional, Beta)
  /// Optional. Specification for an Example Store, which manages few-shot examples for the Agent Engine.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineContextSpecExampleStoreConfig?>?
  exampleStoreConfig,

  /// Specification for a Memory Bank, which manages memories for the Agent Engine.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineContextSpecMemoryBankConfig?>?
  memoryBankConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exampleStoreConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineContextSpecExampleStoreConfig,
            Map<String, dynamic>
          >(exampleStoreConfig, (value) => value.toMap()),
      'memoryBankConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineContextSpecMemoryBankConfig,
            Map<String, dynamic>
          >(memoryBankConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exampleStoreConfig: pulumi.decodeOptionalObjectInput(
        map['exampleStoreConfig'],
        AiReasoningEngineContextSpecExampleStoreConfig.fromMap,
      ),
      memoryBankConfig: pulumi.decodeOptionalObjectInput(
        map['memoryBankConfig'],
        AiReasoningEngineContextSpecMemoryBankConfig.fromMap,
      ),
    );
  }
}
