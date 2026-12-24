// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_memory_bank_config_ttl_config_granular_ttl_config.dart';

class const AiReasoningEngineContextSpecMemoryBankConfigTtlConfig({
  /// The default TTL duration of the memories in the Memory Bank.
  final pulumi.Input<String?>? defaultTtl,

  /// The granular TTL configuration of the memories in the Memory Bank.
  /// Structure is documented below.
  final pulumi.Input<
    AiReasoningEngineContextSpecMemoryBankConfigTtlConfigGranularTtlConfig?
  >?
  granularTtlConfig,

  /// The default TTL duration of the memory revisions in the Memory Bank.
  final pulumi.Input<String?>? memoryRevisionDefaultTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultTtl': ?defaultTtl,
      'granularTtlConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineContextSpecMemoryBankConfigTtlConfigGranularTtlConfig,
            Map<String, dynamic>
          >(granularTtlConfig, (value) => value.toMap()),
      'memoryRevisionDefaultTtl': ?memoryRevisionDefaultTtl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultTtl: pulumi.decodeOptionalInput(
        map['defaultTtl'],
        pulumi.decodeString,
      ),
      granularTtlConfig: pulumi.decodeOptionalObjectInput(
        map['granularTtlConfig'],
        AiReasoningEngineContextSpecMemoryBankConfigTtlConfigGranularTtlConfig
            .fromMap,
      ),
      memoryRevisionDefaultTtl: pulumi.decodeOptionalInput(
        map['memoryRevisionDefaultTtl'],
        pulumi.decodeString,
      ),
    );
  }
}
