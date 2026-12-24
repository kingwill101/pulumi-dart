// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_memory_bank_config_customization_config_memory_topic_custom_memory_topic.dart';
import 'ai_reasoning_engine_context_spec_memory_bank_config_customization_config_memory_topic_managed_memory_topic.dart';

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopic({
  /// Optional. Custom memory topic.
  /// Structure is documented below.
  final pulumi.Input<
    AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopicCustomMemoryTopic?
  >?
  customMemoryTopic,

  /// Optional. Managed memory topic.
  /// Structure is documented below.
  final pulumi.Input<
    AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopicManagedMemoryTopic?
  >?
  managedMemoryTopic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customMemoryTopic':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopicCustomMemoryTopic,
            Map<String, dynamic>
          >(customMemoryTopic, (value) => value.toMap()),
      'managedMemoryTopic':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopicManagedMemoryTopic,
            Map<String, dynamic>
          >(managedMemoryTopic, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customMemoryTopic: pulumi.decodeOptionalObjectInput(
        map['customMemoryTopic'],
        AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopicCustomMemoryTopic
            .fromMap,
      ),
      managedMemoryTopic: pulumi.decodeOptionalObjectInput(
        map['managedMemoryTopic'],
        AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopicManagedMemoryTopic
            .fromMap,
      ),
    );
  }
}
