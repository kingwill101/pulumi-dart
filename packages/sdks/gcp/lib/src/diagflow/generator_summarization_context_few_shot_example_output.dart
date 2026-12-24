// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'generator_summarization_context_few_shot_example_output_summary_suggestion.dart';
import 'generator_summarization_context_few_shot_example_output_tool_call_info.dart';

class const GeneratorSummarizationContextFewShotExampleOutput({
  /// Optional. Suggested summary.
  /// Structure is documented below.
  final pulumi.Input<
    GeneratorSummarizationContextFewShotExampleOutputSummarySuggestion?
  >?
  summarySuggestion,

  /// List of request and response for tool calls executed.
  /// Structure is documented below.
  final pulumi.Input<
    List<GeneratorSummarizationContextFewShotExampleOutputToolCallInfo>?
  >?
  toolCallInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'summarySuggestion':
          ?pulumi.Input.mapOptionalInputValue<
            GeneratorSummarizationContextFewShotExampleOutputSummarySuggestion,
            Map<String, dynamic>
          >(summarySuggestion, (value) => value.toMap()),
      'toolCallInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GeneratorSummarizationContextFewShotExampleOutputToolCallInfo>,
            List<Map<String, dynamic>>
          >(
            toolCallInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GeneratorSummarizationContextFewShotExampleOutputToolCallInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      summarySuggestion: pulumi.decodeOptionalObjectInput(
        map['summarySuggestion'],
        GeneratorSummarizationContextFewShotExampleOutputSummarySuggestion
            .fromMap,
      ),
      toolCallInfos: pulumi.decodeOptionalInput(
        map['toolCallInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GeneratorSummarizationContextFewShotExampleOutputToolCallInfo.fromMap,
        ),
      ),
    );
  }
}
