// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'generator_summarization_context_few_shot_example_conversation_context.dart';
import 'generator_summarization_context_few_shot_example_output.dart';
import 'generator_summarization_context_few_shot_example_summarization_section_list.dart';

class const GeneratorSummarizationContextFewShotExample({
  /// Optional. Conversation transcripts.
  /// Structure is documented below.
  final pulumi.Input<
    GeneratorSummarizationContextFewShotExampleConversationContext?
  >?
  conversationContext,

  /// Optional. Key is the placeholder field name in input, value is the value of the placeholder. E.g. instruction contains "@price", and ingested data has &lt;"price", "10"&gt;
  final pulumi.Input<Map<String, String>?>? extraInfo,

  /// Required. Example output of the model.
  /// Structure is documented below.
  required final pulumi.Input<GeneratorSummarizationContextFewShotExampleOutput>
  output,

  /// Summarization sections.
  /// Structure is documented below.
  final pulumi.Input<
    GeneratorSummarizationContextFewShotExampleSummarizationSectionList?
  >?
  summarizationSectionList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationContext':
          ?pulumi.Input.mapOptionalInputValue<
            GeneratorSummarizationContextFewShotExampleConversationContext,
            Map<String, dynamic>
          >(conversationContext, (value) => value.toMap()),
      'extraInfo': ?extraInfo,
      'output':
          pulumi.Input.mapInputValue<
            GeneratorSummarizationContextFewShotExampleOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'summarizationSectionList':
          ?pulumi.Input.mapOptionalInputValue<
            GeneratorSummarizationContextFewShotExampleSummarizationSectionList,
            Map<String, dynamic>
          >(summarizationSectionList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationContext: pulumi.decodeOptionalObjectInput(
        map['conversationContext'],
        GeneratorSummarizationContextFewShotExampleConversationContext.fromMap,
      ),
      extraInfo: pulumi.decodeOptionalInput(
        map['extraInfo'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      output: pulumi.decodeObjectInput(
        map['output'],
        GeneratorSummarizationContextFewShotExampleOutput.fromMap,
      ),
      summarizationSectionList: pulumi.decodeOptionalObjectInput(
        map['summarizationSectionList'],
        GeneratorSummarizationContextFewShotExampleSummarizationSectionList
            .fromMap,
      ),
    );
  }
}
