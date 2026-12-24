// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_memory_bank_config_generation_config_generation_trigger_config.dart';

class const AiReasoningEngineContextSpecMemoryBankConfigGenerationConfig({
  /// Optional. Configuration for triggering memory generation.
  /// Structure is documented below.
  final pulumi.Input<
    AiReasoningEngineContextSpecMemoryBankConfigGenerationConfigGenerationTriggerConfig?
  >?
  generationTriggerConfig,

  /// The model used to generate memories. Format: projects/{project}/locations/{location}/publishers/google/models/{model}.
  required final pulumi.Input<String> model,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'generationTriggerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineContextSpecMemoryBankConfigGenerationConfigGenerationTriggerConfig,
            Map<String, dynamic>
          >(generationTriggerConfig, (value) => value.toMap()),
      'model': model,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      generationTriggerConfig: pulumi.decodeOptionalObjectInput(
        map['generationTriggerConfig'],
        AiReasoningEngineContextSpecMemoryBankConfigGenerationConfigGenerationTriggerConfig
            .fromMap,
      ),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
    );
  }
}
