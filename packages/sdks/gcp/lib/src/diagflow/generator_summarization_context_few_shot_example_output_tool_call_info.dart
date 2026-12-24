// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'generator_summarization_context_few_shot_example_output_tool_call_info_tool_call.dart';
import 'generator_summarization_context_few_shot_example_output_tool_call_info_tool_call_result.dart';

class const GeneratorSummarizationContextFewShotExampleOutputToolCallInfo({
  /// Request for a tool call.
  /// Structure is documented below.
  required final pulumi.Input<
    GeneratorSummarizationContextFewShotExampleOutputToolCallInfoToolCall
  >
  toolCall,

  /// Response for a tool call.
  /// Structure is documented below.
  required final pulumi.Input<
    GeneratorSummarizationContextFewShotExampleOutputToolCallInfoToolCallResult
  >
  toolCallResult,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'toolCall':
          pulumi.Input.mapInputValue<
            GeneratorSummarizationContextFewShotExampleOutputToolCallInfoToolCall,
            Map<String, dynamic>
          >(toolCall, (value) => value.toMap()),
      'toolCallResult':
          pulumi.Input.mapInputValue<
            GeneratorSummarizationContextFewShotExampleOutputToolCallInfoToolCallResult,
            Map<String, dynamic>
          >(toolCallResult, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      toolCall: pulumi.decodeObjectInput(
        map['toolCall'],
        GeneratorSummarizationContextFewShotExampleOutputToolCallInfoToolCall
            .fromMap,
      ),
      toolCallResult: pulumi.decodeObjectInput(
        map['toolCallResult'],
        GeneratorSummarizationContextFewShotExampleOutputToolCallInfoToolCallResult
            .fromMap,
      ),
    );
  }
}
